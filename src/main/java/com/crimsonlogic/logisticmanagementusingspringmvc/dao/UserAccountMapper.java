package com.crimsonlogic.logisticmanagementusingspringmvc.dao;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.UserAccount;
import org.apache.ibatis.annotations.Param;

public interface UserAccountMapper {

    UserAccount findByUsername(@Param("username") String username);

    void insertUserAccount(UserAccount userAccount);
}
