
package com.jsp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jsp.entity.Product;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;

@Controller
public class productController {

    @Autowired
    private EntityManagerFactory emf;

    
    @RequestMapping("/ins")
    public String insert() {
        return "reg.jsp";
    }


    @RequestMapping("/save")
    public String save(
            @RequestParam("name") String name,
            @RequestParam("price") double price,
            @RequestParam("quantity") int quantity) {

        EntityManager em = emf.createEntityManager();
        EntityTransaction et = em.getTransaction();

        Product p = new Product();

        p.setName(name);
        p.setPrice(price);
        p.setQuantity(quantity);

        et.begin();
        em.persist(p);
        et.commit();

        em.close();

        return "redirect:/find";
    }

    
    @RequestMapping("/find")
    public String fetch(Model model) {

        EntityManager em = emf.createEntityManager();

        List<Product> list = em.createQuery("from Product", Product.class).getResultList();

        model.addAttribute("p", list);

        em.close();

        return "display.jsp";
    }

    
    @RequestMapping("/edit/{id}")
    public String edit(@PathVariable("id") int id, Model model) {

        EntityManager em = emf.createEntityManager();

        Product p = em.find(Product.class, id);

        em.close();

        model.addAttribute("p", p);

        return "/edit.jsp";
    }

    
    @RequestMapping("/update")
    public String update(
            @RequestParam("id") int id, @RequestParam("name") String name,@RequestParam("price") double price,
            @RequestParam("quantity") int quantity) {

        EntityManager em = emf.createEntityManager();
        EntityTransaction et = em.getTransaction();

        et.begin();

        Product existing = em.find(Product.class, id);

        if (existing != null) {
            existing.setName(name);
            existing.setPrice(price);
            existing.setQuantity(quantity);
        }

        et.commit();
        em.close();

        return "redirect:/find";
    }

    
    @RequestMapping("/delete/{id}")
    public String delete(@PathVariable("id") int id) {

        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();

        Product p = em.find(Product.class, id);

        if (p != null) {
            em.remove(p);
        }

        em.getTransaction().commit();
        em.close();

        return "redirect:/find";
    }
}
