let user = #{
    name: "Ada",
    role: "admin",
    greet: || `Hello, ${this.name}`,
};

print(user.role);    // admin
print(user.greet()); // Hello, Ada
