type UserProfile record {|
    readonly string userId;
    string name;
    string email;
    string memberSince;
    string tier;
|};

type CustomerDashboard record {|
    UserProfile userProfile;
    OrderSummary[] recentOrders;
    Recomondation recomondations;
    AggregationMetadata _metadata;
|};

type OrderSummary record {|
    string orderId;
    string date;
    decimal total;
    string status;
|};

public type Recomondation record {|
    string productId;
    string name;
    decimal price;
    decimal score;
|};

type AggregationMetadata record {
    int totalTimeMs;
    map<string> sourceStatus;
};
