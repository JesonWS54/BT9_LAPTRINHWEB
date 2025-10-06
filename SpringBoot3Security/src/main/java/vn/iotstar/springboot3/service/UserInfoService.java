package vn.iotstar.springboot3.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import vn.iotstar.springboot3.entity.UserInfo;
import vn.iotstar.springboot3.repository.UserInfoRepository;

@Service
public class UserInfoService implements UserDetailsService {
    
    @Autowired
    private UserInfoRepository repository;
    
    @Autowired
    private PasswordEncoder passwordEncoder;
    
    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        UserInfo userInfo = repository.findByName(username)
                .orElseThrow(() -> new UsernameNotFoundException("user not found: " + username));
        return new UserInfoUserDetails(userInfo);
    }
    
    public String addUser(UserInfo userInfo) {
        userInfo.setPassword(passwordEncoder.encode(userInfo.getPassword()));
        repository.save(userInfo);
        return "Thêm user thành công!";
    }
}