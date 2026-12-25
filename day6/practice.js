async function getUserById(id) {
    try {
        const response = await fetch(
            `https://jsonplaceholder.typicode.com/users/${id}`
        );

        if (!response.ok) {
            throw new Error("Something went wrong");
        }

        const data = await response.json();

        if (!data.id) {
            throw new Error("User not available");
        }

        console.log("Name:", data.name);
        console.log("Username:", data.username);
        console.log("Email:", data.email);

    } catch (error) {
        console.log("Error:", error.message);
    }
}

getUserById(3);