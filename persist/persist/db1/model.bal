import ballerina/persist as _;
import ballerina/time;
import ballerinax/persist.sql;

@sql:Name {value: "vehicle"}
public type Vehicle record {|
    @sql:Generated
    readonly int id;
    @sql:Varchar {length: 50}
    string brand;
    @sql:Varchar {length: 50}
    string model;
    int? year;
    @sql:Decimal {precision: [10, 2]}
    decimal? price;
    VehicleOwnership[] vehicleownerships;
|};

@sql:Name {value: "users"}
public type User record {|
    @sql:Generated
    readonly int id;
    @sql:Varchar {length: 100}
    string name;
    int? age;
    string? address;
    @sql:Name {value: "mobile_no"}
    @sql:Varchar {length: 15}
    string? mobileNo;
    VehicleOwnership[] vehicleownerships;
|};

@sql:Name {value: "vehicle_ownership"}
public type VehicleOwnership record {|
    @sql:Generated
    readonly int id;
    @sql:Name {value: "vehicle_id"}
    int vehicleId;
    @sql:Name {value: "user_id"}
    int userId;
    @sql:Name {value: "ownership_start"}
    time:Date? ownershipStart;
    @sql:Name {value: "ownership_end"}
    time:Date? ownershipEnd;
    @sql:Relation {keys: ["vehicleId"]}
    Vehicle vehicle;
    @sql:Relation {keys: ["userId"]}
    User user;
|};
