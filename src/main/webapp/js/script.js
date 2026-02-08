/* ==========================
   ADVANCED JS LOGIC
========================== */

// 1. Toast Notification System
function showToast(message) {
    let toast = document.getElementById("toast");
    if(!toast) {
        // Create toast element if it doesn't exist
        toast = document.createElement("div");
        toast.id = "toast";
        document.body.appendChild(toast);
    }
    toast.innerHTML = message;
    toast.className = "show";
    setTimeout(() => { toast.className = toast.className.replace("show", ""); }, 5);
}

// 2. Override the addedToCart function
function addedToCart(productName) {
    // This prevents the page from feeling "stale" while the server processes
    showToast("✅ " + productName + " added to cart!");
}

function togglePassword(fieldId) {
    const passwordField = document.getElementById(fieldId);
    if (passwordField.type === "password") {
        passwordField.type = "text";
    } else {
        passwordField.type = "password";
    }
}

// 3. Advanced Form Validation with visual feedback
function validateForm(formType) {
    const email = document.getElementById("email");
    const password = document.getElementById("password");
    let isValid = true;

    if (email.value.trim() === "") {
        email.style.borderColor = "red";
        isValid = false;
    } else {
        email.style.borderColor = "#a6a6a6";
    }

    if (password.value.length < 5) {
        showToast("⚠️ Password must be at least 5 chars");
        password.style.borderColor = "red";
        isValid = false;
    }

    if(isValid) {
        const btn = document.querySelector(".form-box button");
        btn.innerHTML = "Processing...";
        btn.style.opacity = "0.7";
    }

    return isValid;
}

function getSuggestions(val) {
    const res = document.getElementById("suggestion-box");
    res.innerHTML = "";
    
    if (val.length < 2) {
        res.style.display = "none";
        return;
    }

    // Fetch from SuggestionServlet
    fetch("suggest?query=" + val)
        .then(response => response.text())
        .then(data => {
            if (!data) {
                res.style.display = "none";
                return;
            }

            let suggestions = data.split("|");
            res.style.display = "block";
            
            suggestions.forEach(item => {
                let div = document.createElement("div");
                div.innerHTML = item;
                div.classList.add("suggestion-item");
                div.onclick = () => {
                    document.getElementById("search-input").value = item;
                    res.style.display = "none";
                    document.querySelector(".search-container").submit();
                };
                res.appendChild(div);
            });
        });
}

// Close dropdown if user clicks outside
document.addEventListener("click", (e) => {
    if (e.target.id !== "search-input") {
        document.getElementById("suggestion-box").style.display = "none";
    }
});

// 4. Dynamic Header Scroll Effect
window.onscroll = function() {
    const header = document.querySelector(".header");
    if (window.pageYOffset > 50) {
        header.style.padding = "5px 4%";
        header.style.backgroundColor = "rgba(19, 25, 33, 0.95)";
    } else {
        header.style.padding = "10px 4%";
        header.style.backgroundColor = "#131921";
    }
};