-- Authorized documentation and release-history refresh; operational tables and settings are untouched.
begin;
lock table public.training_app_versions,public.training_app_version_changes,public.training_manual_versions in share row exclusive mode;
do $guard$
begin
 if exists(select 1 from public.training_app_versions where is_current and version not in ('2.1.31','2.1.32')) then
  raise exception 'A different release is current; review before applying this update.';
 end if;
 if exists(select 1 from public.training_manual_versions where active and version not in ('4.12','4.13')) then
  raise exception 'A different manual is active; review before applying this update.';
 end if;
 if not exists(select 1 from public.training_manual_versions where version='4.12' and md5(content)='42a79dd493187aa8e61caf9712dad085') then
  raise exception 'The source manual changed; reconcile the documentation before publishing.';
 end if;
 if exists(select 1 from public.training_app_versions where version='2.1.32' and title<>'Report Contents, Catalog Editing and Documentation Update') then
  raise exception 'Version 2.1.32 is already used by another release.';
 end if;
end $guard$;
update public.training_app_versions set is_current=false,updated_at=now() where is_current and version<>'2.1.32';
insert into public.training_app_versions(version,release_date,title,summary,initial_problem,fix_summary,verification_summary,is_current)
values('2.1.32','2026-11-30','Report Contents, Catalog Editing and Documentation Update','Records the Resource Library and Version History fixes delivered November 23 and the catalog/report improvements delivered November 24, 2026. Publishes the updated App User Guide and manual v4.13 on November 30, with instructions for AI description drafts, slide-out editing, assignments, resource uploads, formatted reports, and automatic PDF contents.','Release History stopped at v2.1.31 and the App User Guide/manual still described v2.1.30. The records omitted the Resource Library repair, restored historical releases, description generator, side-panel editing, improved report formatting, and automatic PDF table of contents. Existing instructions still described mandatory assignment details and the earlier report appearance.','Recorded all delivered changes since v2.1.31 and updated the searchable App User Guide and manual v4.13 to the current workflows. The application already supports reviewed description drafts, in-place catalog editing, formatted Saved Items and reports, embedded PDF fonts, and automatically calculated contents links and page numbers. Version badges use the current release record. Earlier history and saved operational content are preserved.','Feature validation was recorded in merged PRs #244–249: transactional Resource Library role/publication checks, safe rich-text and description API checks, TypeScript and production builds, and PDF regression checks for cover offsets, long text/names, multiple contents pages, agency isolation, and changed pagination. The regenerated West Hartford report had 27 pages and 46 verified item links with all description/outcome text preserved. This documentation update checks guide/manual consistency and the release data transaction, then verifies the deployed source and current database records. Authenticated end-user browser UAT, a live AI-provider request, fresh cover generation, actual resource-file transfer, email delivery and background-job execution were not re-tested for this documentation release.',true)
on conflict(version) do update set release_date=excluded.release_date,title=excluded.title,summary=excluded.summary,initial_problem=excluded.initial_problem,fix_summary=excluded.fix_summary,verification_summary=excluded.verification_summary,is_current=true,updated_at=now();
delete from public.training_app_version_changes where version_id=(select id from public.training_app_versions where version='2.1.32');
insert into public.training_app_version_changes(version_id,component,change_summary,sort_order)
select v.id,c.component,c.summary,c.ordinal from public.training_app_versions v cross join (values
('Resource Library','Restored active/sort-order jurisdiction fields and National / General, state and DC lookup values needed for initialization and upload defaults. Existing IDs and settings are preserved. Updated the guide with Add Resource and Upload & Publish steps.',1),
('Complete Version History','Restored 47 historical releases in addition to the two existing entries and sorted the page newest first. This release adds one entry without removing prior history; recovered gaps remain explicitly identified.',2),
('Description Generator','Administrators and Coordinators can generate and edit a description draft from an item name, type and notes. Use Description fills the editor; Create item or Save changes is still required. Expected outcomes are not automatically replaced.',3),
('Item Editor','Add item and Edit item open a side panel with visible save/cancel controls, keyboard focus management, and confirmation before discarding unsaved changes. Editing preserves the catalog list position.',4),
('Saved Items and On-screen Report','Use readable item cards, larger headings, highlighted detail/outcome areas, safe bold text, semantic bullets and emphasized list labels. Saved wording is preserved.',5),
('PDF Readability','Embed consistent fonts and render bold text and lists, prominent section/item headings, highlighted metadata/outcomes, compact short records, continuation labels and page numbering.',6),
('Automatic Table of Contents','Each exported PDF with assigned items includes contents after the optional cover, grouped by item type, with every assigned item and a clickable destination. Printed page numbers exclude the cover and are calculated after pagination.',7),
('User Guide and Manual','Publish manual v4.13 and refresh the App User Guide for current catalog editing, description drafts, agency overviews/logos, bulk assignment, optional details, Unassign, tool counts, resource uploads, sign-in/password recovery and complete release history.',8)
) c(component,summary,ordinal) where v.version='2.1.32';
update public.training_manual_versions set active=false,updated_at=now() where active and version<>'4.13';
insert into public.training_manual_versions(version,content,active,published_at,updated_at)
values('4.13',$manual_v4_13$# Backtrace Training Administration — User Manual

Manual version 4.13 · Application version 2.1.32 · Updated November 30, 2026

Core workflow: Request → assign/schedule → generate class → attendance/check-in → close/finalize → certificates/history.

## Sign-in and Passwords

Audience: All active users

Sign in, control password visibility, and manage your password.

1. Use the Show password slider on the sign-in page when you need to check the entered password. Passwords start hidden.
2. New staff accounts receive an account email with a temporary password and sign-in link when delivery succeeds. Replace the temporary password when prompted on first sign-in.
3. If the account email was not sent, contact the administrator for the temporary password. Administrators should review the result shown after creating an account.
4. Use Forgot password? on the sign-in page to request a recovery link. Follow the link and set a new password.
5. When already signed in, open My Account to change your password.

Application page: /account

## 1. Dashboard

Audience: All active users

Use the dashboard as the operational starting point for open requests, upcoming training, agencies, and quick actions. Use the gold Back to dashboard or Return to dashboard button to return from another page.

1. Review Open Requests, Received, Upcoming 30 Days, Unassigned, and Active Agencies.
2. Use Upcoming Training to see confirmed classes in the next 30 days.
3. Use Quick Actions to open Today, Requests, Attendance, Attendees, Agency History, or Completion.
4. Administrators also see read-only System Status, release lineage, and Bug Report summaries.
5. Administrators and Trainers see Notifications Needing Attention above the metrics. Review unread notices, open actions, overdue actions, and the latest five items.
6. Use View notification to open notification history, or Take action to open the corresponding request, calendar, or Trainer Workspace.
7. Reading a notice does not complete its action. Pending assignment responses, declined assignments needing administration, missing assignment/scheduling, and current conflicts clear when the underlying request is resolved.
8. Counts refresh every 30 seconds while visible, when you return to the tab, and after read-status changes. Use Refresh notifications to retry a connection failure. Overdue dates use the request time zone.

Application page: /

## 2. Using Tooltips

Audience: All active users

Use the question-mark icons beside important controls for short, page-specific guidance.

1. Hover over or focus a question-mark icon to read its tooltip.
2. On a touch screen, tap the icon to open the tooltip and tap it again to close it.
3. Press Escape to close an open tooltip when using a keyboard.
4. Use this guide when you need the complete workflow, permissions, or record-protection rules.

Application page: /help

## 3. Training Requests

Audience: All active users; edits depend on role

Review agency requests, open a specific request, and share the public agency request form.

1. Open Training > Requests.
2. Search or filter the request list.
3. Use Agency Request Link & QR to copy the public form URL, open the form, or save its QR code.
4. Select Open on a request to go directly to that request record.
5. Use Download CSV to export the currently filtered request list.

Application page: /requests

## 4. Edit, Assign & Schedule a Request

Audience: Administrator / Coordinator / assigned Trainer

Maintain request details, assign a trainer, confirm the schedule, and add a Teams meeting link for virtual/hybrid training.

1. Open the request from Training Requests or a deep link.
2. Administrators can edit the full agency, contact, training-type, resource, module, and internal-note record.
3. Administrators and Coordinators choose the assigned trainer, confirmed date, and confirmed start time.
4. Select Confirm Schedule. The server checks trainer conflicts before saving.
5. For Virtual or Hybrid training, Administrators and Coordinators can save an approved Microsoft Teams meeting link. The assigned trainer can save it in Trainer Workspace after accepting the request.
6. Trainers can edit only unlocked requests they created or that are assigned to them.

Note: Completed, Closed, Archived, Cancelled, and Finalized records remain locked.

Application page: /requests/edit

## 5. Accept or Decline a Training Assignment

Audience: Assigned Trainer; Administrator / Coordinator review

Respond to an assigned request and provide the meeting link after accepting Virtual or Hybrid training.

1. Open Trainer Workspace and locate the assigned request.
2. Select Accept, or enter a decline reason and select Decline. Only the assigned active trainer can respond.
3. Administration receives an in-app notification, and the response is saved in the request history.
4. After accepting Virtual or Hybrid training, enter the Microsoft Teams Meeting Link and select Save Teams Link. In Person training does not show this field.
5. Administrators and Coordinators can review responses in Trainer Workspace and use Manage Request to change the assignment.
6. Reassigning a request resets its response to Pending. For classes that have not opened registration, the previous Teams link is cleared.

Note: Responses are locked once a class is In Progress, Closed, Completed, or Archived. Contact administration to change an existing response or decline a class with open registration.

Application page: /trainer-workspace

## 6. Training Calendar

Audience: All active users; scheduling is manager-only

Use month, week, or day views to manage the confirmed schedule, unassigned work, conflicts, and trainer workload.

1. Open Training > Calendar.
2. Switch between Month, Week, and Day.
3. Filter by trainer, status, or search text.
4. Select a scheduled event or an unassigned request to review details.
5. Administrators and Coordinators can set the trainer/date/time and select Save Schedule.
6. Resolve any overlap shown by the conflict check before saving.

Application page: /calendar

## 7. Today

Audience: All active users

Run the day-of-training workflow from one screen.

1. Open Training > Today.
2. Trainers see only classes assigned to them; other permitted roles see the scheduled day view.
3. Use Start Class when the class is ready to begin.
4. Open Attendance, the Request record, or Join Teams directly from the class card.
5. Use Close Class when training is finished; the workflow can hand off to Completion.

Application page: /today

## 8. Classes & Attendance

Audience: All active users with workflow permissions

Generate secure class access, manage roster eligibility, print class documents, issue certificates, and work with historical classes.

1. Open Training > Classes and Attendance.
2. Select an active class. Past/closed classes are never kept in the active-class selector.
3. Use Generate Class to create or rotate the secure attendance link. Rotating the link invalidates the previous token.
4. Copy Link, Open Public Page, or Download QR to share the self-service sign-up/check-in page.
5. After the class is generated, use Add Attendee for manual roster entry. Select Check in attendee now when the person is already present.
6. Use Generate Certificate only for an eligible checked-in attendee. Use Ineligible when a roster member should not receive a certificate; an already-issued certificate remains permanent.
7. Use Issue Certificates to Checked-In to process all eligible checked-in attendees that do not already have certificates.
8. Use Print Sign-In Sheet for the roster. Trainer Information PDF includes agency/contact details, Agency Trainer Contact Information, modules, resources, requirements, Teams information when applicable, attendance information, and directions.
9. Use Start Class and Close Class for the day-of-training lifecycle. A Closed class must be finalized in Completion before it becomes Completed.
10. Use Past Training Classes to search historical classes, open full details, print the class roster, export the search results or an individual class CSV, and view stored certificates. Historical documents use the actual training date when a finalized completion record provides one.

Note: The removed paper-sign-in import workflow is intentionally not part of the current application.

Application page: /classes

## 9. Completions & Certificates

Audience: Authorized training staff

Save completion drafts, finalize Closed classes, and review the permanent certificates tied to a completion.

1. Open Training > Completions and Certificates.
2. Closed classes appear under Closed — Awaiting Finalization.
3. Open a class and confirm the actual training date, start/end time, minutes, attendee count, modules completed, notes, follow-up, and optional agency feedback.
4. Use Save Draft when the record is not ready to finalize.
5. Use Finalize Completion only after the record is correct. Finalization marks the request/class Completed and applies the existing checked-in certificate issuance rules.
6. Use View in the Certificates column to list issued certificates for that completion.
7. Open certificates through their protected UUID/public-id record. Existing certificates are not regenerated when a completion is reviewed.

Application page: /completions

## 10. Attendee Directory

Audience: All active users

Search people rather than raw roster rows and review their full class/certificate history.

1. Open People > Attendees.
2. Search by name, email, Badge # / ID #, or agency.
3. Select a person to open their profile history.
4. Review classes, certificates, first seen, and last training metrics.
5. Open a stored certificate from the class-history table.
6. Use Download CSV for the filtered directory.

Application page: /attendees

## 11. Agency Directory

Audience: Administrator / Coordinator

Create, edit, activate, or deactivate agencies used by Requests and Agency Portal.

1. Open People > Agencies.
2. Search or filter Active/Inactive agencies.
3. Use New Agency to create an agency profile.
4. Use Edit to maintain agency and contact information.
5. Use Activate/Deactivate to control whether an agency is operational for manager workflows.
6. Export the filtered agency list to CSV when needed.

Application page: /agencies

## 12. Agency Training History

Audience: All active users

Review each agency’s training history, personnel trained, certificates, upcoming classes, and portal activity.

1. Open People > Agency History.
2. Search for and select an agency.
3. Review agency profile/contact information and summary metrics.
4. Review each historical class, trainer, attendance count, and certificate count.
5. Use Attendee Directory, Past Classes, or Completions when an individual certificate needs to be opened.

Application page: /agency-history

## 13. Agency Portal

Audience: Administrator / Coordinator

Create and revoke secure agency-specific Training Request links.

1. Open People > Agency Portal.
2. Select Create Agency Portal Link.
3. Choose an active agency and enter a label.
4. Optionally set an expiration date/time and maximum submissions; leave maximum blank for Unlimited.
5. Create the link and copy the full URL immediately—the secure token is only returned at creation time.
6. Use Open Portal to test the generated link.
7. Use Revoke to close an active link when necessary.

Application page: /agency-portal/manage

## 14. Management Reports

Audience: Administrator / Coordinator

Use the management analytics dashboard for demand, completion, workload, agency activity, tools, and request detail.

1. Open Training > Reports.
2. Choose This Year, Last 90 Days, Last 30 Days, All Time, or a custom date range.
3. Review completion rate, training hours, attendees, lead time, and Needs Action.
4. Review monthly volume, trainer workload, agency activity, requested tools, and request detail.
5. Use Print Report or Export CSV for the current date range.

Application page: /reports

## 15. Notifications

Audience: All active users

Review in-app notifications, generate reminders, and maintain read/unread state.

1. Open Notifications.
2. Use Check Reminders to generate deduplicated in-app reminders.
3. Filter by Unread/Read, notification type, or search text.
4. Use Open when a notification contains a valid Backtrace action.
5. Use Mark Read, Mark Unread, or Mark All Read as needed.
6. The navigation badge updates when unread state changes.

Application page: /notifications

## 16. Email Settings

Audience: Administrator

Review the live delivery, queue, provider, webhook, tracking, template, and recent-event state.

1. Open Administration > Email Settings.
2. Confirm Delivery and Delivery Cron show the authorized live state.
3. Review Queue Pending and Failed before any distribution.
4. Confirm Webhook Processing and Tracking remain disabled unless separately authorized.
5. Review configured templates and recent provider delivery events.
6. This page is read-only and cannot change communications settings.

Application page: /email-settings

## 17. Resource Library

Audience: All active users; management is Administrator / Coordinator / Trainer

Browse and version training resources, attach exact published versions to classes, create secure student links, and queue resource distributions.

1. Open Resource Library from the main navigation.
2. Search or filter by state, resource type, product, module, or audience. State assignments and audience are separate: Student + Trainer resources may be shared externally; Trainer Only resources remain internal.
3. Use View to open the current published file and Versions to review version history. Authorized training staff can select Make Current to publish a prior version.
4. Administrators, Coordinators, and Trainers can Add Resource, upload a New Version, or Archive a resource. New uploads are published through the version-publishing workflow.
5. To upload, select Add Resource, enter the title and product, choose the resource type and optional module, confirm the audience and applicable states or National / General, choose the file, and enter its version and any notes. Select Upload & Publish and wait for the published confirmation.
6. Files up to 512 MB are supported. Files over 6 MB use resumable 6 MB upload chunks with retries and upload progress.
7. Select one or more current resource versions and choose a training class. Use Attach to Class to preserve those exact versions with the class record.
8. For Student + Trainer resources, use Copy Secure Link to create a 30-day student link.
9. Email Attendees queues secure distribution messages for all registered attendees or custom addresses. Delivery follows the live Email Settings state, so verify recipients and the queue before submitting.
10. National / General should be used only for resources that apply everywhere; otherwise select the applicable state or states.

Application page: /library

## 18. User Management

Audience: Administrator

Create and administer Training Administration user accounts.

1. Open Administration > Users.
2. Create a Trainer, Coordinator, or Administrator. The application sends an account email with a temporary password and sign-in link. Review the result; if email was not sent, provide the temporary password directly. The user must replace it on first sign-in.
3. Edit the user name, role, and active status as needed.
4. Existing users can also be assigned Viewer.
5. Use Reset Password only when a new temporary password is required.
6. Review the Administration Activity list for recent account-management actions.

Application page: /user-management

## 19. Activity & Audit History

Audience: Administrator

Review exact Backtrace Training audit history across requests, users, agencies, attendance, authentication, and administration.

1. Open Administration > Activity.
2. Use the 7 / 30 / 90 Days or All presets, or set a custom range.
3. Filter by user/system actor, category, or search text.
4. Use View Details to inspect changed fields and previous/new values.
5. Export the filtered audit history to CSV.

Application page: /activity

## 20. Bug Reports

Audience: Administrator; submission is public/authenticated

Track each submitted problem with a ticket number, priority, owner, and change history.

1. Select Report a Problem, describe the steps and expected behavior, and optionally provide contact details. Keep the ticket number shown after submission.
2. Signed-in submitters can use My Reports on Report a Problem to see their own statuses and resolution summaries.
3. Administrators open Administration > Bug Reports and search by ticket, summary, or contact; filter by status, priority, or owner.
4. Open a ticket, assign an active administrator or coordinator, set priority, and move it through Open, In Review, Resolved, or Closed.
5. Enter a resolution summary before resolving or closing a ticket. Internal administrator notes remain private; the resolution summary is visible to the signed-in submitter.
6. Review Change history for who changed each field and when. Refresh before saving if another administrator updated the ticket.
7. Reopen an issue by changing its status to Open or In Review, recording the reason in administrator notes, and selecting Save ticket.

Note: Public submitters receive a reference number. My Reports is available for reports submitted while signed in. Assigning a coordinator records responsibility; only administrators can edit tickets.

Application page: /bug-reports

## 21. System Status & Communications Safety

Audience: Administrator

Review production safeguards without changing protected features.

1. Open Administration > System Status.
2. Confirm Training Administration version and the GitHub + Vercel + Supabase architecture.
3. Confirm Release Writes remain OFF.
4. Confirm Email Delivery reflects the authorized live state. Webhooks and Tracking remain OFF unless separately authorized.
5. Review Email Delivery Cron status together with Email Delivery before sending.
6. Confirm the protected email-queue DELETE/TRUNCATE guard is ON.
7. Review the live email queue count before any distribution.
8. Run read-only connectivity checks when needed.

Note: The demo email queue was intentionally cleared. Continue to verify recipients, queue totals, and the live delivery state before sending.

Application page: /health

## Release notes — 2.1.18

- Bug reports receive a unique reference number. Administrators track priority, ownership, status, private notes, public resolution summaries, and change history. Signed-in submitters can review their own reports.
- Trainer Workspace supports acceptance, decline reasons, and approved Microsoft Teams links after acceptance.
- Dashboard communications status reads the live delivery settings.
- Basic Backtrace Search certificates display 4 Hours. Reopening an existing certificate preserves its original attendee details and avoids duplicate delivery.
- Production email delivery was tested and receipt confirmed. Consult live Email Settings for the current queue and delivery state.



## 22. Test Data Cleanup

Audience: Administrator

Remove exact test records and their linked database records through a reviewed cleanup.

1. Open Administration > Test Data Cleanup.
2. Choose a record category, search, and select only records you know are test data. Selections can span categories.
3. Select Preview cleanup and review every linked record. Download the preview CSV if needed.
4. If shared records block deletion, remove the shared parent or add the linked record only if it is also test data.
5. Confirm all listed records are test data and type the exact DELETE count TEST RECORDS phrase shown.
6. Select Delete reviewed test data. Record the cleanup reference; deleted certificates and share links stop working.
7. Create a new preview if records changed or the 15-minute preview expired.

Application page: /test-data-cleanup

Important: Completed test classes and test certificates can be removed through this workflow. Sign-in accounts, uploaded files, system settings, numbering counters, release history, manuals, and audit logs are excluded. A restricted audit snapshot of deleted database rows is retained. Sent emails cannot be recalled.


## Agency Items & Business Rules

Audience: All active users; edits are Administrator / Coordinator

Create internal agencies and maintain their shared catalog items, overview, logo, and agency-specific rules.

1. Select Business Rules beside the version badge in the application header. Existing agencies appear first as cards with assigned-tool counts and actions to edit, manage tools, or view the report.
2. In Agencies, use an existing agency or create one with its name only. No training history or contact details are required. These are internal Business Rules agencies, kept separately from the training Agency Directory, Training Requests, and Agency Portal.
3. Use the blue Upload CSV button to choose a file with one Agency Name column. Preview rows, exclude spelling variants, and import new agencies. Matching names are skipped without overwriting existing records. Older address columns are accepted but ignored.
4. Use Edit agency to maintain its overview heading, introduction, and key features. Save the agency to make the overview available in its on-screen report and PDF.
5. Add a PNG or JPG agency logo smaller than 2 MB, with dimensions no larger than 4096 by 4096 pixels, then save the agency. PDF cover generation uses the saved logo and agency name.
6. Administrators and Coordinators can create and edit agencies, catalog items, and assignments. Trainers and Viewers can review records and export reports.
7. If another user changed a record, refresh and review it before saving again. Administrators can remove known test records through Test Data Cleanup after reviewing all linked assignments.

Note: Business Rules agencies are an independent internal registry. Training submissions do not add or change these agencies. Shared item details appear in every agency report using that item. Data source and retention remain specific to each agency/item assignment; retention rules do not automatically delete source-system data.

Application page: /business-rules

## Item Catalog and Editing

Audience: All active users; edits are Administrator / Coordinator

Maintain reusable item descriptions and outcomes, and edit items without scrolling back to the top of the catalog.

1. Open Business Rules > Item catalog. Saved items are grouped as Tool, Dashboard, Smart Tool, or Misc., with alphabetical names and category counts.
2. Select Add item to create a new item, or Edit item on an existing card. The editor opens in a side panel beside the list. You can also choose an existing item from the selector.
3. Enter a unique item name, select its type, and maintain the description and expected outcome. Use blank lines for paragraphs, **bold text** for emphasis, and lines beginning with a dash and a space for bullets. A short label followed by a colon at the start of a bullet is highlighted when displayed.
4. Use Create item or Save changes in the editor footer. The saved list updates after the item is saved.
5. Use Cancel, Close, or Escape to leave the editor. If changes are unsaved, choose Keep editing or Discard changes.
6. Saved Items and the on-screen report show larger item headings, highlighted detail sections, bold text, and properly formatted lists. Formatting does not rewrite the stored wording.

Application page: /business-rules?tab=items

## Generate an Item Description

Audience: Administrator / Coordinator

Create an AI-assisted draft from the item details, review it, and decide whether to use it.

1. Open an item in the Item catalog editor and enter its name and type.
2. Select Generate Description. Enter the key features or notes that should be included, then select Generate Draft.
3. Review and edit Suggested description for accuracy. Use Generate Again for another draft, Discard Draft to remove the suggestion, or Cancel generation while it is running.
4. Select Use Description to place the reviewed draft into the Description field. The expected outcome is not replaced.
5. Select Create item or Save changes to store the description. Generating a draft or selecting Use Description does not save the item by itself.

Note: Review generated text before saving it. If generation returns an error, your existing item content remains available for manual editing.

Application page: /business-rules?tab=items

## Agency Item Assignment

Audience: All active users; edits are Administrator / Coordinator

Assign and unassign tools while keeping each agency’s data sources and retention rules separate.

1. Open Business Rules > Agency Item Assignment and choose the agency. Review the Assigned and available-tool counts; search filters the visible list without changing those totals.
2. Select tools from Add tools, or use Add All Tools to the Agency to select all unassigned catalog items, including items outside the current search filter. Existing assignments and entered details are preserved.
3. Review Assignment details. Saved assignments appear immediately, and short descriptions beneath tool names help identify the items.
4. Data source, retention value, and unit are optional. Leave them blank or clear an existing value when it is not specified. Entered values still receive validation.
5. Select Save assignments to save up to 100 new or edited agency/item pairs together. Use Assigned and Edit to revise saved details. Save or clear your selection before switching agencies.
6. Use Unassign beside a saved tool and confirm the named tool and agency. This removes only that agency’s assignment; the shared catalog item and other agency assignments remain available. The tool becomes available to assign again.
7. If any row is invalid or changed by another user, none of the batch is saved and entered values remain. After a conflict, clear selection, refresh records, and select the affected tools again.

Application page: /business-rules?tab=assign

## Agency Business Rules Report and PDF

Audience: All active users

Review the formatted agency report and produce a PDF with an automatic, clickable table of contents.

1. Open Business Rules > Agency Business Rules Report and select an agency.
2. Review the agency overview and assigned items, grouped by item type and sorted alphabetically. The report uses the same readable cards, bold labels, paragraphs, and lists as Saved Items.
3. Review the highlighted data source, retention, and expected outcome sections. Blank assignment details display as Not specified. Update shared descriptions in Item catalog and agency-specific details in Agency Item Assignment.
4. Save the agency logo before exporting. Select Export PDF and keep the page open while the progress panel creates the cinematic cover and prepares the download. The cover includes the agency name, logo, and date printed.
5. The PDF automatically includes a table of contents after the cover when the agency has assigned items. It lists the agency overview or summary and every assigned item, grouped by type, with page numbers and clickable links.
6. Select a contents entry to jump to that section or item. The printed page numbers exclude the cover and match the report footers. Page numbers and links are recalculated each time a PDF is produced.
7. Long text continues across labeled pages. Reports include embedded readable fonts, formatted bold text and bullets, highlighted details, and page numbering. No assigned items means no empty contents page.
8. After changing items, assignments, or the agency overview, export a fresh PDF. Previously downloaded files do not update automatically.

Application page: /business-rules?tab=report

## Release notes — 2.1.22

- Original problem: Resource Library had no saved agency/item registry for agency-specific data sources, retention rules, expected outcomes, or an agency business rules PDF.
- Fix: Added Agencies, Item catalog, Agency Item Assignment, and Agency Business Rules Report with reusable shared agencies, saved catalog items, agency-specific assignments, filtered lists, page descriptions, compact PDF export, role permissions, and concurrent-edit protection.
- Added catalog items and assignments to the existing exact-record administrator test-data cleanup workflow.
- Updated the App User Guide and manual to document the registry and its connection to future training requests.

## Agency import

Audience: Administrator / Coordinator

1. Select Business Rules beside the version badge, then Agencies. Select the blue Upload CSV button to the right of Create agency (above the fields on smaller screens).
2. Choose your existing CSV file. Use one column named Agency Name. Save Excel files as CSV first. Older five-column CSVs remain accepted, but address/location columns are ignored and only the name is imported.
3. Upload a CSV up to 1 MB with at most 500 agency rows. Review the preview and exclude names that are alternate spellings or abbreviations of an existing agency. Cancel import saves nothing.
4. Select Import new agencies. Names that match existing agencies or another row, ignoring capitalization and repeated spaces, are skipped. Existing internal agency details, inactive status, and business rules are preserved. Training agencies are not imported or updated by this button. The database rechecks names while saving.
5. All rows save together. Invalid data or a permission error saves no rows. Correct the file and preview again. Trainers and Viewers cannot import.

## Release notes — 2.1.23

- Original problem: Free-text agency submissions could create duplicate agencies and overwrite registered agency details. Agencies also had to be entered one at a time.
- Fix: Public training requests match established names without changing registry data. Unrecognized names wait for Administrator review. Added an internal agency-match selector and a CSV Import Data button with template, preview, row exclusion, duplicate skipping, transactional saves, and database permissions.

## Release notes — 2.1.24

- Original problem: The internal Business Rules workflow shared agency records with training, exposing it to free-text training names and unrelated training agency changes.
- Fix: Added a separate internal Business Rules agency registry. Existing agencies are copied once without contact information, and saved assignment IDs, sources, and retention periods are preserved. Future creation, edits, imports, and deletes are independent of training.
- Agency Form, import, assignments, and PDF reports use the internal registry. Administrator/Coordinator edits and Trainer/Viewer reads remain available only to active signed-in staff.
- Test Data Cleanup distinguishes Business Rules agencies from Training agencies. The training request editor opens the training Agency Directory for agency matching.

## Business Rules navigation

- Business Rules is a separate application module at /business-rules. Select the Business Rules button beside the version badge in the header; the first tab opens Agencies.
- The button appears only after an active Administrator, Coordinator, Trainer, or Viewer profile is verified. Administrators and Coordinators create/import/edit; Trainers and Viewers review and export reports. Signed-out, inactive, or unrecognized profiles do not see the button and cannot access registry records.
- The button marks the current Business Rules page, supports keyboard focus, and wraps with the version badge on smaller screens. Staff profile access is rechecked during header refresh and on window focus.
- Resource Library contains training resources. Its former Business Rules navigation link has been removed. Old /library/business-rules bookmarks redirect to the new page and retain query parameters such as the selected tab.

## Release notes — 2.1.25

- Original problem: The independent Business Rules module was still placed under Resource Library and had no direct header access.
- Fix: Moved forms and reports to /business-rules and added a Business Rules button beside the version badge, visible only to verified active staff with access. Removed Resource Library navigation and retained old-link redirects. Updated the App User Guide, manual v4.7, and release history.

## Release notes — 2.1.26

- Original problem: Assigning tools one at a time required repeated form entry and scrolling between agency selection, tool details, and saved assignments.
- Fix: Added searchable multi-tool selection, a compact editable assignment table, an Assigned view for existing rules, and visible agency/save controls. Each tool retains its own agency data source and retention period.
- Save up to 100 new and edited assignments in one atomic batch. Invalid rows, duplicate pairs, and concurrent changes roll back the entire batch. Entered values remain available after a failed save.
- Updated App User Guide, manual v4.8, and release history. Existing assignments and PDF reports are preserved.

## Release notes — 2.1.27

- Original problem: The agency CSV action included a template-download button when the intended action was to upload a file.
- Fix: The Agency form now has a single Upload CSV button that opens the CSV file picker. Removed the template download and listed the required CSV columns on the form. File preview, duplicate skipping, and import permissions remain in place.
- Updated App User Guide, manual v4.9, and release history.

## Release notes — 2.1.28

- Original problem: Upload CSV blended into the instructional text and was difficult to find.
- Fix: Moved Upload CSV to the right of the Create/Edit agency heading with a prominent blue style, upload icon, and clear keyboard focus. On smaller screens, the button fills the available width below the heading. CSV preview and import behavior are retained.
- Updated App User Guide, manual v4.10, and release history.

## Release notes — 2.1.29

- Original problem: Dashboard return actions appeared as plain text links with inconsistent visibility across screens.
- Fix: Applied one shared gold button style to all 27 existing dashboard return actions across 23 screens, including account, business rules, administration, training, help, and error states. Added hover, active, and keyboard focus styling, with larger touch targets on touch devices. Navigation targets and public-form return behavior remain in place.
- Updated App User Guide, manual v4.11, and release history.

## Release notes — 2.1.30

- Original problem: Creating an internal Business Rules agency required an address/location form that was unnecessary for assigning tools.
- Fix: Create/Edit Agency now contains only Agency name. CSV upload accepts a single Agency Name column, previews only names, and imports only names. Older five-column CSVs remain accepted with address columns ignored. Existing stored information and assignments are preserved when names are edited.
- Updated App User Guide, manual v4.12, and release history.

## Version History

Audience: Administrator

Review the complete release history and the recorded problem, fix, and verification for each release.

1. Select the version badge in the application header or open Version History from the Help menu.
2. The current release is marked Current release and appears with the newest versions first.
3. Select Show details for a release, or use Expand All and Collapse All to control the complete list.
4. Use Refresh history to reload the current records and Download CSV to export the release notes.
5. Historical entries preserve recovered information. A missing original date or test record is identified in the recovery notes instead of being presented as a verified result.

Application page: /version-history

## Release notes — 2.1.31

- Recorded the cumulative sign-in, catalog grouping, agency assignment, optional details, Unassign, available-count, description-preview, and report-section improvements delivered through November 23, 2026.
- Restored historical releases with explicit recovery notes where original dates or verification records were unavailable.

## Release notes — 2.1.32

- Recorded the November 23 Resource Library repair and the November 24 description generator, slide-out item editor, richer Saved Items/report formatting, PDF typography, and automatic item-level table of contents.
- Updated the App User Guide and manual v4.13 on November 30, 2026, including resource-upload steps, account recovery, assignment controls, and Version History guidance.
- Existing agency and item wording is preserved. Release History retains the prior entries.
$manual_v4_13$,true,now(),now())
on conflict(version) do update set content=excluded.content,active=true,published_at=now(),updated_at=now();
do $verify$
begin
 if (select count(*) from public.training_app_versions where is_current)<>1 or not exists(select 1 from public.training_app_versions where version='2.1.32' and is_current) then
  raise exception 'Current release verification failed.';
 end if;
 if (select count(*) from public.training_manual_versions where active)<>1 or not exists(select 1 from public.training_manual_versions where version='4.13' and active) then
  raise exception 'Active manual verification failed.';
 end if;
 if (select count(*) from public.training_app_version_changes c join public.training_app_versions v on v.id=c.version_id where v.version='2.1.32')<>8 then
  raise exception 'Release change list verification failed.';
 end if;
 if (select md5(jsonb_agg(to_jsonb(v)-'is_current'-'updated_at' order by version)::text) from public.training_app_versions v where version<>'2.1.32')<>'c8cf42df8a0f98f6473117a5c518fd2e' then
  raise exception 'Earlier release records changed; review before publishing.';
 end if;
 if (select md5(jsonb_agg(to_jsonb(c) order by c.id)::text) from public.training_app_version_changes c join public.training_app_versions v on v.id=c.version_id where v.version<>'2.1.32')<>'49c300f49031139b8deeb35d48bf8fa1' then
  raise exception 'Earlier release change records changed; review before publishing.';
 end if;
end $verify$;
commit;
