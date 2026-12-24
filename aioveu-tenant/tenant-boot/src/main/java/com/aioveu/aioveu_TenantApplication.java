package com.aioveu;


import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.cloud.openfeign.EnableFeignClients;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableDiscoveryClient
@EnableScheduling
@EnableConfigurationProperties  // 启用配置属性扫描
@EnableFeignClients(basePackages = {
        "com.aioveu.auth.api",
        "com.aioveu.tenant.api"
})
// 确保扫描到正确的包
@MapperScan("com.aioveu.tenant.**.mapper") // 2. 加上这行注解
public class aioveu_TenantApplication {


    public static void main(String[] args) {

        SpringApplication.run(

                aioveu_TenantApplication.class, args);
        System.out.println("租户微服务tenant系统启动 Hello, World!");
    }

}