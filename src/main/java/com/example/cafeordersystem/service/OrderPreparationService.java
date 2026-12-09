package com.example.cafeordersystem.service;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Service;

import com.example.cafeordersystem.form.OrderForm;

@Service
public class OrderPreparationService {

	private static final String ORDER_DRAFT_KEY = "orderDraft";

	private final CartService cartService;

	public OrderPreparationService(CartService cartService) {

		this.cartService = cartService;
	}

	public boolean hasCartItems(HttpSession session) {

		return !cartService.getCart(session).isEmpty();
	}

	public void saveDraft(HttpSession session, OrderForm form) {

		OrderForm draft = new OrderForm();

		draft.setCustomerName(form.getCustomerName().trim());
		draft.setEmail(form.getEmail().trim());
		draft.setPhoneNumber(form.getPhoneNumber().trim());

		session.setAttribute(ORDER_DRAFT_KEY, draft);
	}

	public OrderForm getDraft(HttpSession session) {

		Object draft = session.getAttribute(ORDER_DRAFT_KEY);

		if (draft instanceof OrderForm orderForm) {

			return orderForm;
		}

		return null;
	}

	public void clearDraft(HttpSession session) {

		session.removeAttribute(ORDER_DRAFT_KEY);
	}
}