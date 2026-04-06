import ballerina/graphql;

listener graphql:Listener graphqlListener = new (8080);

service /graphql on graphqlListener {
    # "person details"
    # + id - "id of the person"
    resource function get person(@graphql:ID int id) returns Profile {
        return new Profile();
    }

    @graphql:ResourceConfig {
        interceptors: [],
        prefetchMethodName: "",
        cacheConfig: {},
        complexity: 0
    }
    resource function subscribe newsAlert(graphql:Context context, graphql:Field 'field) returns stream<News> {
    }

    remote function updateNews(NewsUpdate newsUpdate = {
                "headline": "",
                "content": ""
            }) returns News {
    }
}
