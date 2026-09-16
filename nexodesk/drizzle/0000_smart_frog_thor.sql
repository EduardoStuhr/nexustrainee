CREATE TABLE `events` (
	`id` text PRIMARY KEY NOT NULL,
	`ticket` text NOT NULL,
	`actor` text NOT NULL,
	`message` text NOT NULL,
	`created` text NOT NULL,
	FOREIGN KEY (`ticket`) REFERENCES `tickets`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE INDEX `idx_events_ticket` ON `events` (`ticket`);--> statement-breakpoint
CREATE TABLE `profiles` (
	`owner` text PRIMARY KEY NOT NULL,
	`role` text DEFAULT 'gestor' NOT NULL
);
--> statement-breakpoint
CREATE TABLE `tickets` (
	`id` text PRIMARY KEY NOT NULL,
	`owner` text NOT NULL,
	`number` integer NOT NULL,
	`customer` integer NOT NULL,
	`title` text NOT NULL,
	`description` text NOT NULL,
	`priority` text NOT NULL,
	`status` text DEFAULT 'aberto' NOT NULL,
	`technician` integer,
	`resolution` text DEFAULT '' NOT NULL,
	`created` text NOT NULL,
	`updated` text NOT NULL,
	`version` integer DEFAULT 1 NOT NULL
);
--> statement-breakpoint
CREATE INDEX `idx_tickets_owner` ON `tickets` (`owner`);