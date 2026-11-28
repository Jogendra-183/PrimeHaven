package com.klu.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import com.klu.entity.User;
import com.klu.repo.UserRepo;

/**
 * Ensures default demo accounts exist on fresh deployments without
 * modifying any existing user rows.
 */
@Component
public class AuthDataSeeder implements CommandLineRunner {

    private final UserRepo userRepo;
    private final PasswordEncoder passwordEncoder;

    public AuthDataSeeder(UserRepo userRepo, PasswordEncoder passwordEncoder) {
        this.userRepo = userRepo;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) {
        seedUser("admin", "admin123", "admin@primehaven.com", "PrimeHaven Admin", "9876543210", 3);
        seedUser("agent", "agent123", "agent@primehaven.com", "PrimeHaven Agent", "9876543211", 2);
        seedUser("client", "client123", "client@primehaven.com", "Valued Client", "9876543212", 1);
    }

    private void seedUser(String username, String rawPassword, String email,
                          String fullName, String phone, int role) {
        if (userRepo.existsByUsernameIgnoreCase(username) || userRepo.existsByEmailIgnoreCase(email)) {
            return;
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(passwordEncoder.encode(rawPassword));
        user.setEmail(email);
        user.setFullName(fullName);
        user.setPhone(phone);
        user.setRole(role);
        userRepo.save(user);
    }
}
