package com.benchmark.springboot;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class SpringBootBenchmark {
    
    @GetMapping("/")
    public String hello() {
        return "Hello World!";
    }
    
    public static void main(String[] args) {
        System.setProperty("server.port", "5511");
        System.setProperty("logging.level.org.springframework", "OFF");
        System.setProperty("logging.level.org.apache.tomcat", "OFF");
        System.setProperty("logging.level.org.apache.catalina", "OFF");
        System.setProperty("logging.level.root", "OFF");
        SpringApplication app = new SpringApplication(SpringBootBenchmark.class);
        app.setLogStartupInfo(false);
        app.run(args);
    }
}