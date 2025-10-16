package com.pft.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.UserDao;
import com.pft.model.User;

@Service
public class UserService {

	private final UserDao userDao;

	@Autowired
	public UserService(UserDao userDao) {
		this.userDao = userDao;
	}

	public Optional<User> login(String email, String rawPassword) {
		Optional<User> userOpt = userDao.findByEmail(email);
		if (userOpt.isPresent()) {
			User user = userOpt.get();
			if (user.getPassword().equals(rawPassword)) {
				return Optional.of(user);
			}
		}
		return Optional.empty();
	}

	public List<User> findAll() {
		return userDao.findAll();
	}

	public Optional<User> findById(int id) {
		return userDao.findById(id);
	}

	public boolean emailExists(String email) {
		return userDao.emailExists(email);
	}

	public User register(User user) {
		return userDao.save(user);
	}

	public boolean updateProfile(User user) {
		return userDao.updateProfile(user);
	}
}
