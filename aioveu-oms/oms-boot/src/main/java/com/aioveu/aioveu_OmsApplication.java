package com.aioveu;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.cloud.openfeign.EnableFeignClients;

/**
 * @ClassName: $ {NAME}
 * @Author: 雒世松
 * @Date: 2025/6/5 17:58
 * @Param:
 * @Return:
 * @Description: TODO
 **/

@SpringBootApplication
@EnableDiscoveryClient
@EnableFeignClients(basePackages = {
        "com.aioveu.ums.api",
        "com.aioveu.pms.api",
        "com.aioveu.pay.api",
        "com.aioveu.tenant.api"
})
//@EnableFeignClients(basePackageClasses = {
//        MemberFeignClient.class,
//        SkuFeignClient.class,
//        PayFeignClient.class,
//        TenantFeignClient.class
//})
public class aioveu_OmsApplication {
    public static void main(String[] args) {

        SpringApplication.run(aioveu_OmsApplication.class, args);
        System.out.println("订单微服务oms系统启动 Hello, World!");
    }
}