package com.klu.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.validation.Valid;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.klu.dto.PropertyRequest;
import com.klu.dto.PropertyResponse;
import com.klu.service.PropertyService;

@RestController
@RequestMapping({"/properties", "/property"})
public class PropertyController {

    private final PropertyService propertyService;

    @Value("${server.port}")
    private String serverPort;

    public PropertyController(PropertyService propertyService) {
        this.propertyService = propertyService;
    }

    @GetMapping("/instance")
    public ResponseEntity<Map<String, Object>> getInstanceInfo() {
        Map<String, Object> info = new HashMap<>();
        info.put("service", "PROPERTY-SERVICE");
        info.put("port", serverPort);
        return ResponseEntity.ok(info);
    }

    @PostMapping({"", "/"})
    public ResponseEntity<PropertyResponse> createProperty(@Valid @RequestBody PropertyRequest request) {
        PropertyResponse created = propertyService.createProperty(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @GetMapping({"", "/"})
    public ResponseEntity<List<PropertyResponse>> getAllProperties(
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String location) {
        List<PropertyResponse> properties = propertyService.getAllProperties(status, location);
        return ResponseEntity.ok(properties);
    }

    @GetMapping("/{id}")
    public ResponseEntity<PropertyResponse> getPropertyById(@PathVariable Long id) {
        PropertyResponse property = propertyService.getPropertyById(id);
        return ResponseEntity.ok(property);
    }

    @PutMapping("/{id}")
    public ResponseEntity<PropertyResponse> updateProperty(
            @PathVariable Long id,
            @Valid @RequestBody PropertyRequest request) {
        PropertyResponse updated = propertyService.updateProperty(id, request);
        return ResponseEntity.ok(updated);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Map<String, Object>> deleteProperty(@PathVariable Long id) {
        propertyService.deleteProperty(id);
        Map<String, Object> response = new HashMap<>();
        response.put("code", 200);
        response.put("message", "Property deleted successfully");
        response.put("serverPort", serverPort);
        return ResponseEntity.ok(response);
    }

    @PutMapping("/{id}/status")
    public ResponseEntity<PropertyResponse> updatePropertyStatus(
            @PathVariable Long id,
            @RequestBody(required = false) Map<String, String> body,
            @RequestParam(required = false) String status) {
        String newStatus = status;
        if ((newStatus == null || newStatus.trim().isEmpty()) && body != null) {
            newStatus = body.get("status");
        }
        PropertyResponse updated = propertyService.updatePropertyStatus(id, newStatus);
        return ResponseEntity.ok(updated);
    }
}
