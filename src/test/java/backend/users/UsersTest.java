package backend.users;

import com.intuit.karate.junit5.Karate;

class UsersTest {

    @Karate.Test
    Karate ejecutarPruebasDeUsuarios() {
        return Karate.run(
                "get-users",
                "post-users",
                "get-user-by-id",
                "put-user",
                "delete-user",
                "negative-users"
        ).relativeTo(getClass());
    }
}