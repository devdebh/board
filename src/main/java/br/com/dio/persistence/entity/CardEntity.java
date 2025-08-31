package br.com.dio.persistence.entity;

import lombok.Data;

@Data
public class CardEntity {
    private Long id;
    private String name;
    private int order;
    private BoardColumn kind;
}
