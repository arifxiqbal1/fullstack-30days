async function getUser() {
    try {
        const response = await fetch("https://jsonplaceholder.typicode.com/posts");

        if (!response.ok) {
            throw new Error("Error happened");
        }

        const allData = await response.json();

        console.log("Total posts:", allData.length);
        console.log("First post title:", allData[0].title);

    } catch (error) {
        console.log(error.message);
    }
}

getUser();