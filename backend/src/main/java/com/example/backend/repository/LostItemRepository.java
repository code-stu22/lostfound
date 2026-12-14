package com.example.backend.repository;

import com.example.backend.entity.LostItem;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface LostItemRepository extends JpaRepository<LostItem, Long> {
    Page<LostItem> findByTitleContaining(String keyword, Pageable pageable);
    List<LostItem> findByUserId(Long userId);
}