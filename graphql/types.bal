
service class Address {
    function init() {
    }

    resource function get street() returns string {
        do {
            return "main";

        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get no() returns int {
        do {
            return 6;

        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get city() returns string {
        do {
            return "deniyaya";

        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }
}

service class Profile {
    function init() {
    }

    resource function get name() returns string {
        do {
            return "dimuthu";

        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get age() returns int {
        do {
            return 4;

        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get address() returns Address {
        do {
            return new Address();

        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }
}

service class News {
    function init() {
    }

    resource function get headline() returns string {
        do {
            panic error("Unimplemented function");
        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get content() returns string {
        do {
            panic error("Unimplemented function");
        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get date() returns string {
        do {
            panic error("Unimplemented function");
        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }

    resource function get author() returns string {
        do {
            panic error("Unimplemented function");
        } on fail error err {
            //handle error
            panic error("Unhandled error");
        }
    }
}

type NewsUpdate record {|
    string headline;
    string content;
|};
