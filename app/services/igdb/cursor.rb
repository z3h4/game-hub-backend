require "base64"
require "digest"
require "openssl"

module Igdb
  # Signed, URL-safe, opaque pagination token: "<base64 payload>.<hmac>"
  class Cursor
    class << self
      def encode(offset:, fingerprint:)
        payload = Base64.urlsafe_encode64({ o: offset, f: fingerprint }.to_json, padding: false)
        "#{payload}.#{sign(payload)}"
      end

      # Returns { offset:, fingerprint: } or nil if the token is malformed or tampered with
      def decode(token)
        payload, signature = token.to_s.split(".", 2)
        return nil if payload.blank? || signature.blank?
        return nil unless ActiveSupport::SecurityUtils.secure_compare(signature, sign(payload))

        data = JSON.parse(Base64.urlsafe_decode64(payload))
        { offset: data["o"].to_i.clamp(0, 100_000), fingerprint: data["f"].to_s }
      rescue ArgumentError, JSON::ParserError
        nil
      end

      # Identifies "the same query", ignoring the position within it
      def fingerprint(*parts)
        Digest::SHA256.hexdigest(parts.to_json).first(12)
      end

      private

      def sign(payload)
        OpenSSL::HMAC.hexdigest("SHA256", Rails.application.secret_key_base, payload)
      end
    end
  end
end