package com.klu.config;

import java.util.List;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import com.klu.entity.Property;
import com.klu.repo.PropertyRepo;

/**
 * Populates initial luxury listings on fresh empty databases.
 */
@Component
public class PropertyDataSeeder implements CommandLineRunner {

    private final PropertyRepo propertyRepo;

    public PropertyDataSeeder(PropertyRepo propertyRepo) {
        this.propertyRepo = propertyRepo;
    }

    @Override
    public void run(String... args) {
        if (propertyRepo.count() > 0) {
            return;
        }

        Property p1 = build("The Aurelia Penthouse", "Panoramic skyline penthouse with private elevator lobby and wrap-around terrace.", "Mumbai, Maharashtra", 42500000.0, "PENTHOUSE", 4, 5, 4200.0, 2L);
        Property p2 = build("Serenity Cliffside Villa", "Architectural minimalist residence overlooking private coastal gardens and infinity lap pool.", "Goa, India", 68000000.0, "VILLA", 5, 6, 5600.0, 2L);
        Property p3 = build("Jubilee Heritage Estate", "Expansive gated bungalow featuring double-height marble atrium and landscaped courtyard.", "Hyderabad, Telangana", 54000000.0, "VILLA", 5, 5, 6100.0, 2L);
        Property p4 = build("Indiranagar Atelier Loft", "Sunlit boutique residence in prime urban neighborhood near dining and private galleries.", "Bengaluru, Karnataka", 18500000.0, "APARTMENT", 3, 3, 2150.0, 2L);

        propertyRepo.saveAll(List.of(p1, p2, p3, p4));
    }

    private Property build(String title, String description, String location, Double price,
                           String type, Integer bedrooms, Integer bathrooms, Double area, Long agentId) {
        Property p = new Property();
        p.setTitle(title);
        p.setDescription(description);
        p.setLocation(location);
        p.setPrice(price);
        p.setPropertyType(type);
        p.setBedrooms(bedrooms);
        p.setBathrooms(bathrooms);
        p.setArea(area);
        p.setStatus("AVAILABLE");
        p.setAgentId(agentId);
        return p;
    }
}
