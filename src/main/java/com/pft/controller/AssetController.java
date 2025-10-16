package com.pft.controller;

import java.sql.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.pft.model.Asset;
import com.pft.model.User;
import com.pft.service.AssetService;

import jakarta.servlet.http.HttpSession;

@Controller // Marks this class as a Spring MVC controller
@RequestMapping("/asset") // Base URL path for all asset-related endpoints
public class AssetController {

	@Autowired
	AssetService assetService; // Injects the AssetService for business logic

	@GetMapping // Handles GET request to /asset
	public String assetHome(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Retrieves the current user from session
		model.addAttribute("assets", assetService.findByUserId(user.getId())); // Adds user's assets to model
		return "asset/asset"; // Returns view name for asset page
	}

	@GetMapping("/getById/{id}") // Handles GET request to fetch asset by ID
	@ResponseBody // Returns asset object as JSON
	public Asset findById(Model model, @PathVariable("id") int id, HttpSession httpSession) {
		return assetService.findByAssetId(id); // Fetches asset by ID
	}

	@DeleteMapping("/deleteById/{id}") // Handles DELETE request to remove asset by ID
	@ResponseBody // Returns boolean response
	public boolean deleteById(Model model, @PathVariable("id") int id) {
		return assetService.deleteAsset(id); // Deletes asset and returns result
	}

	@PostMapping("/edit") // Handles POST request to update asset
	@ResponseBody // Returns plain text response
	public ResponseEntity<String> editAsset(@RequestBody Asset asset, Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Gets current user from session
		asset.setUserId(user.getId()); // Sets user ID in asset object
		assetService.editAsset(asset); // Updates asset in database
		return ResponseEntity.ok("Asset Updated Successfully"); // Sends success message
	}

	@PostMapping("/addAsset") // Handles POST request to add new asset
	public String addAsset(@RequestParam("name") String name, // Gets asset name from form
			@RequestParam("value") double value, // Gets asset value from form
			@RequestParam("description") String desc, // Gets asset description
			@RequestParam("purchaseDate") String date, // Gets purchase date from form
			Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Retrieves current user from session
		Asset asset = new Asset(); // Creates new asset object
		asset.setUserId(user.getId()); // Sets user ID
		asset.setName(name); // Sets asset name
		asset.setValue(value); // Sets asset value
		asset.setDescription(desc); // Sets asset description
		asset.setPurchaseDate(Date.valueOf(date)); // Converts and sets purchase date
		assetService.addAsset(asset); // Saves asset to database
		return "redirect:/asset"; // Redirects to asset list page
	}
}
