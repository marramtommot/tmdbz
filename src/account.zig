const std = @import("std");

const types = @import("types.zig");

pub fn Api(comptime ClientType: type) type {
    return struct {
        client: *ClientType,

        pub fn details(self: @This(), session_id: []const u8) !std.json.Parsed(types.AccountDetails) {
            return self.client.fetchAccountDetails(session_id);
        }

        pub fn watchlistMovies(
            self: @This(),
            account_id: u64,
            session_id: []const u8,
            page: ?u32,
        ) !std.json.Parsed(types.MovieListResponse) {
            return self.client.fetchAccountWatchlistMovies(account_id, session_id, page);
        }

        pub fn watchlistTv(
            self: @This(),
            account_id: u64,
            session_id: []const u8,
            page: ?u32,
        ) !std.json.Parsed(types.SearchResponse) {
            return self.client.fetchAccountWatchlistTv(account_id, session_id, page);
        }
    };
}
