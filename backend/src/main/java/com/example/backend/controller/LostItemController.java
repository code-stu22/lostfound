package com.example.backend.controller;

import com.example.backend.dto.Result;
import com.example.backend.entity.LostItem;
import com.example.backend.repository.LostItemRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.*;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/items")
public class LostItemController {

    @Autowired
    private LostItemRepository repository;

    @GetMapping("/page")
    public Result<Page<LostItem>> page(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String keyword) {
        Pageable pageable = PageRequest.of(page - 1, size, Sort.by(Sort.Direction.DESC, "id"));
        if (keyword != null && !keyword.isEmpty()) {
            return Result.success(repository.findByTitleContaining(keyword, pageable));
        }
        return Result.success(repository.findAll(pageable));
    }

    @PostMapping
    public Result<LostItem> add(@RequestBody LostItem item) {
        item.setStatus("PENDING");
        item.setCreateTime(LocalDateTime.now());
        item.setUpdateTime(LocalDateTime.now());
        return Result.success(repository.save(item));
    }

    @PutMapping("/{id}/audit")
    public Result<LostItem> audit(@PathVariable Long id, @RequestBody Map<String, String> body) {
        LostItem item = repository.findById(id).orElse(null);
        if (item == null) return Result.error("记录不存在");
        item.setStatus(body.get("status"));
        item.setAuditRemark(body.get("remark"));
        item.setUpdateTime(LocalDateTime.now());
        return Result.success(repository.save(item));
    }

    @DeleteMapping("/{id}")
    public Result<String> delete(@PathVariable Long id) {
        repository.deleteById(id);
        return Result.success("删除成功");
    }

    @GetMapping("/my/{userId}")
    public Result<List<LostItem>> my(@PathVariable Long userId) {
        return Result.success(repository.findByUserId(userId));
    }
}