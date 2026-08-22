package com.crimsonlogic.logisticmanagementusingspringmvc.service;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.UserAccount;

public interface IUserAccountService {

    UserAccount findByUsername(String username);

    void createUserAccount(UserAccount userAccount);
}