package com.vegetable.service;

import com.vegetable.pojo.Vegetable;

import java.util.List;

public interface VegetableService {
    List<Vegetable> findAll();
    Vegetable findById(Integer id);
    int add(Vegetable vegetable);
    int update(Vegetable vegetable);
    int delete(Integer id);
    boolean buyVegetable(Integer id, Integer quantity);
}