
const programmingBooks = books.filter(book => {
    return book.category === "Programming";
});

console.log("Problem 1:", programmingBooks);



const unpaidFines = fines.filter(fine => fine.paid === false);

const totalUnpaidFines = unpaidFines.reduce((total, fine) => {
    return total + fine.amount;
}, 0);

console.log("Problem 2:", totalUnpaidFines);



const availableBooks = books.filter(book => book.available === true);

console.log("Problem 3:", availableBooks);


const selectedBook = books.find(book => book.id === 5);

console.log("Problem 4:", selectedBook);




const cheapestFirst = [...books].sort((a, b) => {
    return a.price - b.price;
});

console.log("Problem 5 - Cheapest first:", cheapestFirst);

const expensiveFirst = [...books].sort((a, b) => {
    return b.price - a.price;
});

console.log("Most expensive first:", expensiveFirst);




const increasedPrices = books.map(book => {
    return {
        ...book,
        price: book.price * 1.10
    };
});

console.log("Problem 6:", increasedPrices);




const inventoryValue = books.reduce((total, book) => {
    return total + book.price;
}, 0);

console.log("Problem 7:", inventoryValue);





const bookTitles = books.map(book => book.title);

console.log("Problem 8:", bookTitles);





const categoryCounts = books.reduce((counts, book) => {
    if (counts[book.category]) {
        counts[book.category]++;
    } else {
        counts[book.category] = 1;
    }

    return counts;
}, {});

console.log("Problem 9:", categoryCounts);



const oldestMember = members.reduce((oldest, member) => {
    if (member.age > oldest.age) {
        return member;
    }

    return oldest;
});

console.log("Problem 10:", oldestMember);




const membersByCourse = members.reduce((groups, member) => {
    if (!groups[member.course]) {
        groups[member.course] = [];
    }

    groups[member.course].push(member.name);

    return groups;
}, {});

console.log("Problem 11:", membersByCourse);




const sortedIssues = [...issues].sort((a, b) => {
    return new Date(a.dueDate) - new Date(b.dueDate);
});

console.log("Problem 12:", sortedIssues);




const uniqueCategories = [...new Set(categories)];

console.log("Problem 13:", uniqueCategories);



const { title, price } = books[0];

console.log("Book title:", title);
console.log("Book price:", price);

// Create a copy of the books array
const copiedBooks = [...books];

// Add a new book to the copy
copiedBooks.push({
    id: 9,
    title: "JavaScript Advanced",
    category: "Programming",
    price: 900,
    available: true
});

console.log("Original array length:", books.length);
console.log("Copied array length:", copiedBooks.length);




const memberReports = members.map(member => {
    return `Member: ${member.name} | Course: ${member.course} | Age: ${member.age}`;
});

console.log("Problem 15: Member Reports");

memberReports.forEach(report => {
    console.log(report);
});
