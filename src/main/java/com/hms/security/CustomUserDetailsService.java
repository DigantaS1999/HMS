package com.hms.security;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Component;

import com.hms.dao.UserDAO;
import com.hms.model.User;

@Component
public class CustomUserDetailsService implements UserDetailsService {

	@Autowired
	private UserDAO userdao;

	@Override
	public UserDetails loadUserByUsername(String userName) throws UsernameNotFoundException {
		User entity = userdao.findByUserName(userName);
		if (entity == null) {
			throw new UsernameNotFoundException("User not found: " + userName);
		}
		return org.springframework.security.core.userdetails.User.withUsername(entity.getUserName())
				.password(entity.getPassword()) // BCrypt hash
				.authorities(new SimpleGrantedAuthority("ROLE_" + entity.getRole().name())).build();
	}
}