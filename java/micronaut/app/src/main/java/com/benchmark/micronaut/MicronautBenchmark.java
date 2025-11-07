package com.benchmark.micronaut;

import io.micronaut.runtime.Micronaut;

public class MicronautBenchmark {

    public static void main(String[] args) {
        // Startup messages removed for production-like setup
        Micronaut.run(MicronautBenchmark.class, args);
    }
}
