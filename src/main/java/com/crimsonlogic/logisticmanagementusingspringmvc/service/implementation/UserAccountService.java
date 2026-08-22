package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.UserAccountMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.UserAccount;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IUserAccountService;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;

@Service
public class UserAccountService implements IUserAccountService {

    private final UserAccountMapper userAccountMapper;

    public UserAccountService(UserAccountMapper userAccountMapper) {
        this.userAccountMapper = userAccountMapper;
    }

    @Override
    public UserAccount findByUsername(String username) {
        return userAccountMapper.findByUsername(username);
    }

    @Override
    public void createUserAccount(UserAccount userAccount) {
        
        try {

        	userAccountMapper.insertUserAccount(userAccount);

	    } catch (DuplicateKeyException e) {

	        throw new DuplicateResourceException(
	            "username already exist"
	        );
	    }
    }
}