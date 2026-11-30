/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Lab 6: interface exported by the hello1 module
 */

#ifndef HELLO1_H
#define HELLO1_H

/*
 * print_hello() - print "Hello, world!" and remember in a list
 * the time just before and just after the print.
 *
 * Lab 6: on the HELLO_FAIL_CALL-th call an error is injected on purpose:
 * the list element pointer is set to NULL as if kmalloc() failed,
 * which leads to a kernel Oops (NULL pointer dereference).
 *
 * Return: 0 on success.
 */
int print_hello(void);

#endif /* HELLO1_H */
