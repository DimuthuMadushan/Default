import ballerina/http;

# Fetch user profile. Returns a default on failure.
function fetchUserProfile(string userId) returns UserProfile|error {
    UserProfile|error result = userClient->get("users");
    UserProfile var1 = check userClient->get("users");
    if result is error {
        UserProfile user = {userId: userId, name: "unknown", email: "", memberSince: "", tier: "standard"};
        return user;
    }
    return result;

}
