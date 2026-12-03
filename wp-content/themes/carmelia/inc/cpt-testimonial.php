<?php
/**
 * Custom Post Type: Testimonial.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

function carmelia_register_testimonial_cpt() {
	register_post_type( 'testimonial', array(
		'labels' => array(
			'name'          => __( 'Testimonials', 'carmelia' ),
			'singular_name' => __( 'Testimonial', 'carmelia' ),
			'add_new_item'  => __( 'Add New Testimonial', 'carmelia' ),
			'edit_item'     => __( 'Edit Testimonial', 'carmelia' ),
			'all_items'     => __( 'Testimonials', 'carmelia' ),
		),
		'public'       => false,
		'show_ui'      => true,
		'show_in_menu' => true,
		'menu_icon'    => 'dashicons-format-quote',
		'supports'     => array( 'title', 'editor' ),
	) );

	register_post_meta( 'testimonial', 'author_role', array(
		'show_in_rest' => true,
		'single'       => true,
		'type'         => 'string',
		'auth_callback' => function() {
			return current_user_can( 'edit_posts' );
		},
	) );
}
add_action( 'init', 'carmelia_register_testimonial_cpt' );

function carmelia_testimonial_meta_box() {
	add_meta_box( 'carmelia_testimonial_role', __( 'Author Role/Location', 'carmelia' ), 'carmelia_testimonial_meta_box_html', 'testimonial', 'side' );
}
add_action( 'add_meta_boxes', 'carmelia_testimonial_meta_box' );

function carmelia_testimonial_meta_box_html( $post ) {
	wp_nonce_field( 'carmelia_testimonial_save', 'carmelia_testimonial_nonce' );
	$value = get_post_meta( $post->ID, 'author_role', true );
	echo '<label for="carmelia_author_role">' . esc_html__( 'e.g. "Pembaca setia sejak 2015"', 'carmelia' ) . '</label>';
	echo '<input type="text" id="carmelia_author_role" name="carmelia_author_role" value="' . esc_attr( $value ) . '" style="width:100%;margin-top:6px;" />';
}

function carmelia_testimonial_save_meta( $post_id ) {
	if ( ! isset( $_POST['carmelia_testimonial_nonce'] ) || ! wp_verify_nonce( $_POST['carmelia_testimonial_nonce'], 'carmelia_testimonial_save' ) ) {
		return;
	}
	if ( ! current_user_can( 'edit_post', $post_id ) ) {
		return;
	}
	if ( isset( $_POST['carmelia_author_role'] ) ) {
		update_post_meta( $post_id, 'author_role', sanitize_text_field( wp_unslash( $_POST['carmelia_author_role'] ) ) );
	}
}
add_action( 'save_post_testimonial', 'carmelia_testimonial_save_meta' );
