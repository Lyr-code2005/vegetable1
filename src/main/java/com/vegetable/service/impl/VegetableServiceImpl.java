package com.vegetable.service.impl;

import com.vegetable.mapper.VegetableMapper;
import com.vegetable.pojo.Vegetable;
import com.vegetable.service.VegetableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class VegetableServiceImpl implements VegetableService {

    @Autowired
    private VegetableMapper vegetableMapper;

    @Override
    public List<Vegetable> findAll() {
        return vegetableMapper.findAll();
    }

    @Override
    public Vegetable findById(Integer id) {
        return vegetableMapper.findById(id);
    }

    @Override
    public int add(Vegetable vegetable) {
        return vegetableMapper.add(vegetable);
    }

    @Override
    public int update(Vegetable vegetable) {
        return vegetableMapper.update(vegetable);
    }

    @Override
    public int delete(Integer id) {
        return vegetableMapper.delete(id);
    }

    @Override
    public boolean buyVegetable(Integer id, Integer quantity) {
        return vegetableMapper.reduceStock(id, quantity) > 0;
    }
}