const std = @import("std");

const types = @import("types.zig");

pub fn Api(comptime ClientType: type) type {
    return struct {
        client: *ClientType,

        pub fn createRequestToken(self: @This()) !std.json.Parsed(types.AuthenticationRequestTokenResponse) {
            return self.client.createAuthenticationRequestToken();
        }

        pub fn validateWithLogin(
            self: @This(),
            username: []const u8,
            password: []const u8,
            request_token: []const u8,
        ) !std.json.Parsed(types.AuthenticationRequestTokenResponse) {
            return self.client.validateAuthenticationRequestTokenWithLogin(username, password, request_token);
        }

        pub fn createSession(self: @This(), request_token: []const u8) !std.json.Parsed(types.AuthenticationSessionResponse) {
            return self.client.createAuthenticationSession(request_token);
        }
    };
}
