'use client';

import {useMemo,useState} from 'react';
import HelpTip from '../components/help-tip';

type GuideSection={
  title:string;
  audience:string;
  summary:string;
  steps:string[];
  link:string;
  linkLabel:string;
  note?:string;
};

const sections:GuideSection[]=[
 {
  "title": "Dashboard",
  "audience": "All active users",
  "summary": "Use the dashboard as the operational starting point for open requests, upcoming training, agencies, and quick actions.",
  "steps": [
   "Review Open Requests, Received, Upcoming 30 Days, Unassigned, and Active Agencies.",
   "Use Upcoming Training to see confirmed classes in the next 30 days.",
   "Use Quick Actions to open Today, Requests, Attendance, Attendees, Agency History, or Completion.",
   "Administrators also see read-only System Status, release lineage, and Bug Report summaries.",
   "Administrators and Trainers see Notifications Needing Attention above the dashboard metrics. Review unread notices, open actions, overdue actions, and the latest five items.",
   "Use View notification or Take action to open the relevant screen. Reading a notice does not complete its action. Pending assignments, missing scheduling and conflicts clear when the underlying request is resolved.",
   "Notification counts refresh every 30 seconds while visible, when you return to the tab, and when read status changes."
  ],
  "link": "/",
  "linkLabel": "Open Dashboard"
 },
 {
  "title": "Sign-in and Passwords",
  "audience": "All active users",
  "summary": "Sign in, control password visibility, and manage your password.",
  "steps": [
   "Use the Show password slider on the sign-in page when you need to check the entered password. Passwords start hidden.",
   "New staff accounts receive an account email with a temporary password and sign-in link when delivery succeeds. Replace the temporary password when prompted on first sign-in.",
   "If the account email was not sent, contact the administrator for the temporary password. Administrators should review the result shown after creating an account.",
   "Use Forgot password? on the sign-in page to request a recovery link. Follow the link and set a new password.",
   "When already signed in, open My Account to change your password."
  ],
  "link": "/account",
  "linkLabel": "Open My Account"
 },
 {
  "title": "Using Tooltips",
  "audience": "All active users",
  "summary": "Use the question-mark icons beside important controls for short, page-specific guidance.",
  "steps": [
   "Hover over or focus a question-mark icon to read its tooltip.",
   "On a touch screen, tap the icon to open the tooltip and tap it again to close it.",
   "Press Escape to close an open tooltip when using a keyboard.",
   "Use this guide when you need the complete workflow, permissions, or record-protection rules."
  ],
  "link": "/help",
  "linkLabel": "Open Help"
 },
 {
  "title": "Training Requests",
  "audience": "All active users; edits depend on role",
  "summary": "Review agency requests, open a specific request, and share the public agency request form.",
  "steps": [
   "Open Training > Requests.",
   "Search or filter the request list.",
   "Use Agency Request Link & QR to copy the public form URL, open the form, or save its QR code.",
   "Select Open on a request to go directly to that request record.",
   "Use Download CSV to export the currently filtered request list."
  ],
  "link": "/requests",
  "linkLabel": "Open Requests"
 },
 {
  "title": "Edit, Assign & Schedule a Request",
  "audience": "Administrator / Coordinator / assigned Trainer",
  "summary": "Maintain request details, assign a trainer, confirm the schedule, and add a Teams meeting link for virtual/hybrid training.",
  "steps": [
   "Open the request from Training Requests or a deep link.",
   "Administrators can edit the full agency, contact, training-type, resource, module, and internal-note record.",
   "Administrators and Coordinators choose the assigned trainer, confirmed date, and confirmed start time.",
   "Select Confirm Schedule. The server checks trainer conflicts before saving.",
   "For Virtual or Hybrid training, Administrators and Coordinators can save an approved Microsoft Teams meeting link. The assigned trainer can save it in Trainer Workspace after accepting the request.",
   "Trainers can edit only unlocked requests they created or that are assigned to them."
  ],
  "link": "/requests/edit",
  "linkLabel": "Open Request Editor",
  "note": "Completed, Closed, Archived, Cancelled, and Finalized records remain locked."
 },
 {
  "title": "Accept or Decline a Training Assignment",
  "audience": "Assigned Trainer; Administrator / Coordinator review",
  "summary": "Respond to an assigned request and provide the meeting link after accepting Virtual or Hybrid training.",
  "steps": [
   "Open Trainer Workspace and locate the assigned request.",
   "Select Accept, or enter a decline reason and select Decline. Only the assigned active trainer can respond.",
   "Administration receives an in-app notification, and the response is saved in the request history.",
   "After accepting Virtual or Hybrid training, enter the Microsoft Teams Meeting Link and select Save Teams Link. In Person training does not show this field.",
   "Administrators and Coordinators can review responses in Trainer Workspace and use Manage Request to change the assignment.",
   "Reassigning a request resets its response to Pending. For classes that have not opened registration, the previous Teams link is cleared."
  ],
  "link": "/trainer-workspace",
  "linkLabel": "Open Trainer Workspace",
  "note": "Responses are locked once a class is In Progress, Closed, Completed, or Archived. Contact administration to change an existing response or decline a class with open registration."
 },
 {
  "title": "Training Calendar",
  "audience": "All active users; scheduling is manager-only",
  "summary": "Use month, week, or day views to manage the confirmed schedule, unassigned work, conflicts, and trainer workload.",
  "steps": [
   "Open Training > Calendar.",
   "Switch between Month, Week, and Day.",
   "Filter by trainer, status, or search text.",
   "Select a scheduled event or an unassigned request to review details.",
   "Administrators and Coordinators can set the trainer/date/time and select Save Schedule.",
   "Resolve any overlap shown by the conflict check before saving."
  ],
  "link": "/calendar",
  "linkLabel": "Open Calendar"
 },
 {
  "title": "Today",
  "audience": "All active users",
  "summary": "Run the day-of-training workflow from one screen.",
  "steps": [
   "Open Training > Today.",
   "Trainers see only classes assigned to them; other permitted roles see the scheduled day view.",
   "Use Start Class when the class is ready to begin.",
   "Open Attendance, the Request record, or Join Teams directly from the class card.",
   "Use Close Class when training is finished; the workflow can hand off to Completion."
  ],
  "link": "/today",
  "linkLabel": "Open Today"
 },
 {
  "title": "Classes & Attendance",
  "audience": "All active users with workflow permissions",
  "summary": "Generate secure class access, manage roster eligibility, print class documents, issue certificates, and work with historical classes.",
  "steps": [
   "Open Training > Classes and Attendance.",
   "Select an active class. Past/closed classes are never kept in the active-class selector.",
   "Use Generate Class to create or rotate the secure attendance link. Rotating the link invalidates the previous token.",
   "Copy Link, Open Public Page, or Download QR to share the self-service sign-up/check-in page.",
   "After the class is generated, use Add Attendee for manual roster entry. Select Check in attendee now when the person is already present.",
   "Use Generate Certificate only for an eligible checked-in attendee. Use Ineligible when a roster member should not receive a certificate; an already-issued certificate remains permanent.",
   "Use Issue Certificates to Checked-In to process all eligible checked-in attendees that do not already have certificates.",
   "Use Print Sign-In Sheet for the roster. Trainer Information PDF includes agency/contact details, Agency Trainer Contact Information, modules, resources, requirements, Teams information when applicable, attendance information, and directions.",
   "Use Start Class and Close Class for the day-of-training lifecycle. A Closed class must be finalized in Completion before it becomes Completed.",
   "Use Past Training Classes to search historical classes, open full details, print the class roster, export the search results or an individual class CSV, and view stored certificates. Historical documents use the actual training date when a finalized completion record provides one."
  ],
  "link": "/classes",
  "linkLabel": "Open Classes & Attendance",
  "note": "The removed paper-sign-in import workflow is intentionally not part of the current application."
 },
 {
  "title": "Completions & Certificates",
  "audience": "Authorized training staff",
  "summary": "Save completion drafts, finalize Closed classes, and review the permanent certificates tied to a completion.",
  "steps": [
   "Open Training > Completions and Certificates.",
   "Closed classes appear under Closed — Awaiting Finalization.",
   "Open a class and confirm the actual training date, start/end time, minutes, attendee count, modules completed, notes, follow-up, and optional agency feedback.",
   "Use Save Draft when the record is not ready to finalize.",
   "Use Finalize Completion only after the record is correct. Finalization marks the request/class Completed and applies the existing checked-in certificate issuance rules.",
   "Use View in the Certificates column to list issued certificates for that completion.",
   "Open certificates through their protected UUID/public-id record. Existing certificates are not regenerated when a completion is reviewed."
  ],
  "link": "/completions",
  "linkLabel": "Open Completions"
 },
 {
  "title": "Attendee Directory",
  "audience": "All active users",
  "summary": "Search people rather than raw roster rows and review their full class/certificate history.",
  "steps": [
   "Open People > Attendees.",
   "Search by name, email, Badge # / ID #, or agency.",
   "Select a person to open their profile history.",
   "Review classes, certificates, first seen, and last training metrics.",
   "Open a stored certificate from the class-history table.",
   "Use Download CSV for the filtered directory."
  ],
  "link": "/attendees",
  "linkLabel": "Open Attendees"
 },
 {
  "title": "Agency Directory",
  "audience": "Administrator / Coordinator",
  "summary": "Create, edit, activate, or deactivate agencies used by Requests and Agency Portal.",
  "steps": [
   "Open People > Agencies.",
   "Search or filter Active/Inactive agencies.",
   "Use New Agency to create an agency profile.",
   "Use Edit to maintain agency and contact information.",
   "Use Activate/Deactivate to control whether an agency is operational for manager workflows.",
   "Export the filtered agency list to CSV when needed."
  ],
  "link": "/agencies",
  "linkLabel": "Open Agencies"
 },
 {
  "title": "Agency Training History",
  "audience": "All active users",
  "summary": "Review each agency’s training history, personnel trained, certificates, upcoming classes, and portal activity.",
  "steps": [
   "Open People > Agency History.",
   "Search for and select an agency.",
   "Review agency profile/contact information and summary metrics.",
   "Review each historical class, trainer, attendance count, and certificate count.",
   "Use Attendee Directory, Past Classes, or Completions when an individual certificate needs to be opened."
  ],
  "link": "/agency-history",
  "linkLabel": "Open Agency History"
 },
 {
  "title": "Agency Portal",
  "audience": "Administrator / Coordinator",
  "summary": "Create and revoke secure agency-specific Training Request links.",
  "steps": [
   "Open People > Agency Portal.",
   "Select Create Agency Portal Link.",
   "Choose an active agency and enter a label.",
   "Optionally set an expiration date/time and maximum submissions; leave maximum blank for Unlimited.",
   "Create the link and copy the full URL immediately—the secure token is only returned at creation time.",
   "Use Open Portal to test the generated link.",
   "Use Revoke to close an active link when necessary."
  ],
  "link": "/agency-portal/manage",
  "linkLabel": "Open Agency Portal"
 },
 {
  "title": "Management Reports",
  "audience": "Administrator / Coordinator",
  "summary": "Use the management analytics dashboard for demand, completion, workload, agency activity, tools, and request detail.",
  "steps": [
   "Open Training > Reports.",
   "Choose This Year, Last 90 Days, Last 30 Days, All Time, or a custom date range.",
   "Review completion rate, training hours, attendees, lead time, and Needs Action.",
   "Review monthly volume, trainer workload, agency activity, requested tools, and request detail.",
   "Use Print Report or Export CSV for the current date range."
  ],
  "link": "/reports",
  "linkLabel": "Open Reports"
 },
 {
  "title": "Notifications",
  "audience": "All active users",
  "summary": "Review in-app notifications, generate reminders, and maintain read/unread state.",
  "steps": [
   "Open Notifications.",
   "Use Check Reminders to generate deduplicated in-app reminders.",
   "Filter by Unread/Read, notification type, or search text.",
   "Use Open when a notification contains a valid Backtrace action.",
   "Use Mark Read, Mark Unread, or Mark All Read as needed.",
   "The navigation badge updates when unread state changes."
  ],
  "link": "/notifications",
  "linkLabel": "Open Notifications"
 },
 {
  "title": "Email Settings",
  "audience": "Administrator",
  "summary": "Review the live delivery, queue, provider, webhook, tracking, template, and recent-event state.",
  "steps": [
   "Open Administration > Email Settings.",
   "Confirm Delivery and Delivery Cron show the authorized live state.",
   "Review Queue Pending and Failed before any distribution.",
   "Confirm Webhook Processing and Tracking remain disabled unless separately authorized.",
   "Review configured templates and recent provider delivery events.",
   "This page is read-only and cannot change communications settings."
  ],
  "link": "/email-settings",
  "linkLabel": "Open Email Settings"
 },
 {
  "title": "Resource Library",
  "audience": "All active users; management is Administrator / Coordinator / Trainer",
  "summary": "Browse and version training resources, attach exact published versions to classes, create secure student links, and queue resource distributions.",
  "steps": [
   "Open Resource Library from the main navigation.",
   "Search or filter by state, resource type, product, module, or audience. State assignments and audience are separate: Student + Trainer resources may be shared externally; Trainer Only resources remain internal.",
   "Use View to open the current published file and Versions to review version history. Authorized training staff can select Make Current to publish a prior version.",
   "Administrators, Coordinators, and Trainers can Add Resource, upload a New Version, or Archive a resource. New uploads are published through the version-publishing workflow.",
   "To upload, select Add Resource, enter the title and product, choose the resource type and optional module, confirm the audience and applicable states or National / General, choose the file, and enter its version and any notes. Select Upload & Publish and wait for the published confirmation.",
   "Files up to 512 MB are supported. Files over 6 MB use resumable 6 MB upload chunks with retries and upload progress.",
   "Select one or more current resource versions and choose a training class. Use Attach to Class to preserve those exact versions with the class record.",
   "For Student + Trainer resources, use Copy Secure Link to create a 30-day student link.",
   "Email Attendees queues secure distribution messages for all registered attendees or custom addresses. Delivery follows the live Email Settings state, so verify recipients and the queue before submitting.",
   "National / General should be used only for resources that apply everywhere; otherwise select the applicable state or states."
  ],
  "link": "/library",
  "linkLabel": "Open Resource Library"
 },
 {
  "title": "Agency Items & Business Rules",
  "audience": "All active users; edits are Administrator / Coordinator",
  "summary": "Create internal agencies and maintain their shared catalog items, overview, logo, and agency-specific rules.",
  "steps": [
   "Select Business Rules beside the version badge in the application header. Existing agencies appear first as cards with assigned-tool counts and actions to edit, manage tools, or view the report.",
   "In Agencies, use an existing agency or create one with its name only. No training history or contact details are required. These are internal Business Rules agencies, kept separately from the training Agency Directory, Training Requests, and Agency Portal.",
   "Use the blue Upload CSV button to choose a file with one Agency Name column. Preview rows, exclude spelling variants, and import new agencies. Matching names are skipped without overwriting existing records. Older address columns are accepted but ignored.",
   "Use Edit agency to maintain its overview heading, introduction, and key features. Save the agency to make the overview available in its on-screen report and PDF.",
   "Add a PNG or JPG agency logo smaller than 2 MB, with dimensions no larger than 4096 by 4096 pixels, then save the agency. PDF cover generation uses the saved logo and agency name.",
   "Administrators and Coordinators can create and edit agencies, catalog items, and assignments. Trainers and Viewers can review records and export reports.",
   "If another user changed a record, refresh and review it before saving again. Administrators can remove known test records through Test Data Cleanup after reviewing all linked assignments."
  ],
  "link": "/business-rules",
  "linkLabel": "Open Agency Business Rules",
  "note": "Business Rules agencies are an independent internal registry. Training submissions do not add or change these agencies. Shared item details appear in every agency report using that item. Data source and retention remain specific to each agency/item assignment; retention rules do not automatically delete source-system data."
 },
 {
  "title": "Item Catalog and Editing",
  "audience": "All active users; edits are Administrator / Coordinator",
  "summary": "Maintain reusable item descriptions and outcomes, and edit items without scrolling back to the top of the catalog.",
  "steps": [
   "Open Business Rules > Item catalog. Saved items are grouped as Tool, Dashboard, Smart Tool, or Misc., with alphabetical names and category counts.",
   "Select Add item to create a new item, or Edit item on an existing card. The editor opens in a side panel beside the list. You can also choose an existing item from the selector.",
   "Enter a unique item name, select its type, and maintain the description and expected outcome. Use blank lines for paragraphs, **bold text** for emphasis, and lines beginning with a dash and a space for bullets. A short label followed by a colon at the start of a bullet is highlighted when displayed.",
   "Use Create item or Save changes in the editor footer. The saved list updates after the item is saved.",
   "Use Cancel, Close, or Escape to leave the editor. If changes are unsaved, choose Keep editing or Discard changes.",
   "Saved Items and the on-screen report show larger item headings, highlighted detail sections, bold text, and properly formatted lists. Formatting does not rewrite the stored wording."
  ],
  "link": "/business-rules?tab=items",
  "linkLabel": "Open Item Catalog"
 },
 {
  "title": "Generate an Item Description",
  "audience": "Administrator / Coordinator",
  "summary": "Create an AI-assisted draft from the item details, review it, and decide whether to use it.",
  "steps": [
   "Open an item in the Item catalog editor and enter its name and type.",
   "Select Generate Description. Enter the key features or notes that should be included, then select Generate Draft.",
   "Review and edit Suggested description for accuracy. Use Generate Again for another draft, Discard Draft to remove the suggestion, or Cancel generation while it is running.",
   "Select Use Description to place the reviewed draft into the Description field. The expected outcome is not replaced.",
   "Select Create item or Save changes to store the description. Generating a draft or selecting Use Description does not save the item by itself."
  ],
  "link": "/business-rules?tab=items",
  "linkLabel": "Open Item Catalog",
  "note": "Review generated text before saving it. If generation returns an error, your existing item content remains available for manual editing."
 },
 {
  "title": "Agency Item Assignment",
  "audience": "All active users; edits are Administrator / Coordinator",
  "summary": "Assign and unassign tools while keeping each agency’s data sources and retention rules separate.",
  "steps": [
   "Open Business Rules > Agency Item Assignment and choose the agency. Review the Assigned and available-tool counts; search filters the visible list without changing those totals.",
   "Select tools from Add tools, or use Add All Tools to the Agency to select all unassigned catalog items, including items outside the current search filter. Existing assignments and entered details are preserved.",
   "Review Assignment details. Saved assignments appear immediately, and short descriptions beneath tool names help identify the items.",
   "Data source, retention value, and unit are optional. Leave them blank or clear an existing value when it is not specified. Entered values still receive validation.",
   "Select Save assignments to save up to 100 new or edited agency/item pairs together. Use Assigned and Edit to revise saved details. Save or clear your selection before switching agencies.",
   "Use Unassign beside a saved tool and confirm the named tool and agency. This removes only that agency’s assignment; the shared catalog item and other agency assignments remain available. The tool becomes available to assign again.",
   "If any row is invalid or changed by another user, none of the batch is saved and entered values remain. After a conflict, clear selection, refresh records, and select the affected tools again."
  ],
  "link": "/business-rules?tab=assign",
  "linkLabel": "Open Agency Item Assignment"
 },
 {
  "title": "Agency Business Rules Report and PDF",
  "audience": "All active users",
  "summary": "Review the formatted agency report and produce a PDF with an automatic, clickable table of contents.",
  "steps": [
   "Open Business Rules > Agency Business Rules Report and select an agency.",
   "Review the agency overview and assigned items, grouped by item type and sorted alphabetically. The report uses the same readable cards, bold labels, paragraphs, and lists as Saved Items.",
   "Review the highlighted data source, retention, and expected outcome sections. Blank assignment details display as Not specified. Update shared descriptions in Item catalog and agency-specific details in Agency Item Assignment.",
   "Save the agency logo before exporting. Select Export PDF and keep the page open while the progress panel creates the cinematic cover and prepares the download. The cover includes the agency name, logo, and date printed.",
   "The PDF automatically includes a table of contents after the cover when the agency has assigned items. It lists the agency overview or summary and every assigned item, grouped by type, with page numbers and clickable links.",
   "Select a contents entry to jump to that section or item. The printed page numbers exclude the cover and match the report footers. Page numbers and links are recalculated each time a PDF is produced.",
   "Long text continues across labeled pages. Reports include embedded readable fonts, formatted bold text and bullets, highlighted details, and page numbering. No assigned items means no empty contents page.",
   "After changing items, assignments, or the agency overview, export a fresh PDF. Previously downloaded files do not update automatically."
  ],
  "link": "/business-rules?tab=report",
  "linkLabel": "Open Agency Business Rules Report"
 },
 {
  "title": "User Management",
  "audience": "Administrator",
  "summary": "Create and administer Training Administration user accounts.",
  "steps": [
   "Open Administration > Users.",
   "Create a Trainer, Coordinator, or Administrator. The application sends an account email with a temporary password and sign-in link. Review the result; if email was not sent, provide the temporary password directly. The user must replace it on first sign-in.",
   "Edit the user name, role, and active status as needed.",
   "Existing users can also be assigned Viewer.",
   "Use Reset Password only when a new temporary password is required.",
   "Review the Administration Activity list for recent account-management actions."
  ],
  "link": "/user-management",
  "linkLabel": "Open User Management"
 },
 {
  "title": "Activity & Audit History",
  "audience": "Administrator",
  "summary": "Review exact Backtrace Training audit history across requests, users, agencies, attendance, authentication, and administration.",
  "steps": [
   "Open Administration > Activity.",
   "Use the 7 / 30 / 90 Days or All presets, or set a custom range.",
   "Filter by user/system actor, category, or search text.",
   "Use View Details to inspect changed fields and previous/new values.",
   "Export the filtered audit history to CSV."
  ],
  "link": "/activity",
  "linkLabel": "Open Activity History"
 },
 {
  "title": "Bug Reports",
  "audience": "Administrator; submission is public/authenticated",
  "summary": "Track each submitted problem with a ticket number, priority, owner, and change history.",
  "steps": [
   "Select Report a Problem, describe the steps and expected behavior, and optionally provide contact details. Keep the ticket number shown after submission.",
   "Signed-in submitters can use My Reports on Report a Problem to see their own statuses and resolution summaries.",
   "Administrators open Administration > Bug Reports and search by ticket, summary, or contact; filter by status, priority, or owner.",
   "Open a ticket, assign an active administrator or coordinator, set priority, and move it through Open, In Review, Resolved, or Closed.",
   "Enter a resolution summary before resolving or closing a ticket. Internal administrator notes remain private; the resolution summary is visible to the signed-in submitter.",
   "Review Change history for who changed each field and when. Refresh before saving if another administrator updated the ticket.",
   "Reopen an issue by changing its status to Open or In Review, recording the reason in administrator notes, and selecting Save ticket."
  ],
  "link": "/bug-reports",
  "linkLabel": "Open Bug Reports",
  "note": "Public submitters receive a reference number. My Reports is available for reports submitted while signed in. Assigning a coordinator records responsibility; only administrators can edit tickets."
 },
 {
  "title": "System Status & Communications Safety",
  "audience": "Administrator",
  "summary": "Review production safeguards without changing protected features.",
  "steps": [
   "Open Administration > System Status.",
   "Confirm Training Administration version and the GitHub + Vercel + Supabase architecture.",
   "Confirm Release Writes remain OFF.",
   "Confirm Email Delivery reflects the authorized live state. Webhooks and Tracking remain OFF unless separately authorized.",
   "Review Email Delivery Cron status together with Email Delivery before sending.",
   "Confirm the protected email-queue DELETE/TRUNCATE guard is ON.",
   "Review the live email queue count before any distribution.",
   "Run read-only connectivity checks when needed."
  ],
  "link": "/health",
  "linkLabel": "Open System Status",
  "note": "The demo email queue was intentionally cleared. Continue to verify recipients, queue totals, and the live delivery state before sending."
 },
 {
  "title": "Test Data Cleanup",
  "audience": "Administrator",
  "summary": "Remove exact test records and their linked database records through a reviewed cleanup.",
  "steps": [
   "Open Administration > Test Data Cleanup.",
   "Choose a record category, search, and select only records you know are test data. Selections can span categories.",
   "Select Preview cleanup and review every linked record. Download the preview CSV if needed.",
   "If shared records block deletion, remove the shared parent or add the linked record only if it is also test data.",
   "Confirm all listed records are test data and type the exact DELETE count TEST RECORDS phrase shown.",
   "Select Delete reviewed test data. Record the cleanup reference; deleted certificates and share links stop working.",
   "Create a new preview if records changed or the 15-minute preview expired."
  ],
  "link": "/test-data-cleanup",
  "linkLabel": "Open Test Data Cleanup",
  "note": "Completed test classes and test certificates can be removed through this workflow. Sign-in accounts, uploaded files, system settings, numbering counters, release history, manuals, and audit logs are excluded. A restricted audit snapshot of deleted database rows is retained. Sent emails cannot be recalled."
 },
 {
  "title": "Version History",
  "audience": "Administrator",
  "summary": "Review the complete release history and the recorded problem, fix, and verification for each release.",
  "steps": [
   "Select the version badge in the application header or open Version History from the Help menu.",
   "The current release is marked Current release and appears with the newest versions first.",
   "Select Show details for a release, or use Expand All and Collapse All to control the complete list.",
   "Use Refresh history to reload the current records and Download CSV to export the release notes.",
   "Historical entries preserve recovered information. A missing original date or test record is identified in the recovery notes instead of being presented as a verified result."
  ],
  "link": "/version-history",
  "linkLabel": "Open Version History"
 }
];

const roles=[
 ['Administrator','Full administration, user management, agencies/portal, request editing, scheduling, reports, audits, system status, and resource management.'],
 ['Coordinator','Manager scheduling and agency/portal workflows, reports, and operational training management without Administrator-only system/user controls.'],
 ['Trainer','Works with unlocked requests created by or assigned to the trainer and runs assigned day-of-training workflows.'],
 ['Viewer','Read-only access where permitted by application/database policy.']
];

export default function HelpPage(){
 const [search,setSearch]=useState('');
 const filtered=useMemo(()=>{const term=search.trim().toLowerCase();return sections.filter(section=>!term||[section.title,section.audience,section.summary,...section.steps,section.note||''].join(' ').toLowerCase().includes(term));},[search]);
 return <main className="shell app-guide-page">
  <header className="legacy-page-header app-guide-header"><div><span className="library-eyebrow">BACKTRACE TRAINING ADMINISTRATION</span><h1 className="help-heading">App User Guide<HelpTip text="Use this searchable guide for complete workflows. The question-mark icons throughout the application provide shorter page-specific guidance."/></h1><p>Updated operational guide for Training Administration v2.1.32. Manual v4.13. Updated November 30, 2026.</p></div><div className="app-guide-actions"><button onClick={()=>window.print()}>Print Guide</button><a className="dashboard-return-button" href="/">Back to Dashboard</a></div></header>

  <section className="app-guide-intro"><div><strong>Core workflow</strong><p>Request → assign/schedule → generate class → attendance/check-in → close/finalize → certificates/history.</p></div><div><strong>Protected production state</strong><p>Release writes remain protected. Use System Status and Email Settings for the live communications state.</p></div></section>

  <section className="legacy-panel"><div className="panel-heading"><div><h2>Role Guide</h2><span>What each application role is intended to do</span></div></div><div className="app-guide-role-grid">{roles.map(([role,description])=><article key={role}><strong>{role}</strong><p>{description}</p></article>)}</div></section>

  <section className="legacy-panel app-guide-search-panel"><label>SEARCH THIS GUIDE<input value={search} onChange={event=>setSearch(event.target.value)} placeholder="Try: certificate, schedule, agency portal, report, notification..."/></label><button onClick={()=>setSearch('')}>Clear</button></section>

  <section className="app-guide-sections">{filtered.map((section,index)=><article id={section.title.toLowerCase().replace(/&/g,'and').replace(/[^a-z0-9]+/g,'-').replace(/(^-|-$)/g,'')} className="app-guide-section" key={section.title}><header><div><span>SECTION {String(index+1).padStart(2,'0')} · {section.audience}</span><h2>{section.title}</h2><p>{section.summary}</p></div><a href={section.link}>{section.linkLabel}</a></header><ol>{section.steps.map(step=><li key={step}>{step}</li>)}</ol>{section.note&&<div className="app-guide-note"><strong>Important</strong><span>{section.note}</span></div>}</article>)}</section>

  {!filtered.length&&<section className="legacy-panel"><p>No guide sections match that search. Clear the search and try again.</p></section>}

  <section className="legacy-panel app-guide-troubleshooting"><h2>Troubleshooting</h2><div><article><strong>A button is unavailable</strong><p>Check the record status and your role. Completed/Archived records and manager-only operations are intentionally locked.</p></article><article><strong>A class is missing from the active selector</strong><p>Past or closed classes belong under Past Training Classes, where history, sign-in information, and certificates remain available.</p></article><article><strong>A schedule will not save</strong><p>Confirm trainer/date/time are set and resolve any trainer overlap shown by the conflict checker.</p></article><article><strong>A certificate is not visible</strong><p>Confirm the attendee was checked in and certificate issuance completed. Use Past Classes, Attendee Directory, or Completions to reopen an existing certificate.</p></article><article><strong>Something is not working</strong><p>Use <a href="/report-problem">Report a Problem</a> and include the page, component, what happened, and the expected result.</p></article></div></section>
 </main>;
}

