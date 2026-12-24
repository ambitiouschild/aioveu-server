package com.aioveu;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.cloud.openfeign.EnableFeignClients;

/**
 *@ClassName: $ {NAME}
 *@Author: 雒世松
 *@Date: 2025/6/5 18:24
 *@Param:
 *@Return:
 *@Description: TODO
 **/

@SpringBootApplication
@EnableDiscoveryClient
@EnableFeignClients(basePackages = {
        "com.aioveu.ums.api",
        "com.aioveu.pms.api",
        "com.aioveu.tenant.api"
})
public class aioveu_PmsApplication {
    public static void main(String[] args) {

        SpringApplication.run(aioveu_PmsApplication.class, args);
        System.out.println("商品微服务pms系统启动 Hello, World!");
    }
}