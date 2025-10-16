package com.pft.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.CategoryDao;
import com.pft.model.Category;

@Service
public class CategoryService {
	@Autowired
	private CategoryDao categoryDao;

	public List<Category> getCategories() {
		return categoryDao.getCategories();
	}

	public List<Category> getExpCategories() {
		return categoryDao.getExpCategories();
	}

}
