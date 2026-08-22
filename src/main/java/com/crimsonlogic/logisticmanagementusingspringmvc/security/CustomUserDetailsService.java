package com.crimsonlogic.logisticmanagementusingspringmvc.security;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.UserAccount;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IUserAccountService;

import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;

@Service
public class CustomUserDetailsService implements UserDetailsService {

	private final IUserAccountService userAccountService;

	public CustomUserDetailsService(IUserAccountService userAccountService) {
		this.userAccountService = userAccountService;
	}

	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {

		UserAccount userAccount = userAccountService.findByUsername(username);

		if (userAccount == null) {

			throw new UsernameNotFoundException("User not found: " + username);
		}

		return new User(userAccount.getUsername(), userAccount.getPassword(), userAccount.getEnabled(), true, true,
				true, Collections.singletonList(new SimpleGrantedAuthority("ROLE_" + userAccount.getRole().name())));
	}
}