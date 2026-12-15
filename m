Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320928;
	b=1/9rJdv2e7SRXBjdo99nXzDDfuyMXJ02EmsVWehJPBGALFXLFLLtCR+iaIGhOD7sUvxa
	 gdB39e2QV4LTLW9NJPKgNb6EgNns4CMDZ3jHDcBDE5Ff4+lYh2VMqw8cyRC/Mxbj4ZSbI
	 OqE75+1Lddg3i6QfUEJl0KRG+2014uNZ73OIrWgIwcWByN4zoU+mbzVE5Wq8E0ldAdFo3
	 HhSJCKyA9VgwTjlkYQxqa+edd/J7CJ12SoUcgbVQdkeKv3MVGhI2CUyy88HWiWXKoSXMo
	 yKeQi9SPa6ze1CYWiLRAbzdLdtgoeOk8a0Ef7BpQmAF8VmgOr8c/xcdI2Er0Yh+xb5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320928;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YOAoIS4htotHodzOgg/v60pTBPdPJAjUmKR8M+KsPhA=;
	b=fWYEsXYyCDUZVXtljdmBq31cRSWDhMtZnJVeIYSTleB87mh3lKAIoeT84RFXgZogRkZX
	 kaspJNnCxiBsce6H8QgzexUDECh3uYOME8bcZLSVloB3JwcpPMJHLGiKFKzR3U0SorY+w
	 VRJhfmlHcMCngvPPPzj5lyFJ50DvYkPNMzpyZVSuAdP897H+ywon6GxZlNAuUbKTpm7og
	 +Ze3XELnAspJx7FMfd+bgnBj8XgXCmhPjJnoBTmoHT0BZouCbj7/XZ7jURei1po1WuZBQ
	 wjwk74HvmWNTMXtQKuTclHSpqeVF5sm8VJc2tmWWHaHEnkiucssEyMppObRjw1wl9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=FY9k7bT5;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5B20606A32C
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B20606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=FY9k7bT5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=FY9k7bT5kqF5Sh+Yd0/w7AcbTkWmjBNT4MuyKPRZjC5PggsgpWjCJSyx01lBCUjRDGrRirdOY3hI/
	 wK+gvAx7hKHPgcfrMuH8dFTD21aF7dkVt8k+jhyql3U6bANcG2veP6HjI/LDRBhJDxBKQTklyQhkHN
	 HYWPWomVXsoOzJG0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b20f0dae47-d1191;
	Tue, 15 Dec 2026 15:48:43 +0800 (CST)
X-RM-TRANSID:2ee66b20f0dae47-d1191
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[10.55.1.72])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b20f0d9fbe-4b80a;
	Tue, 15 Dec 2026 15:48:43 +0800 (CST)
X-RM-TRANSID:2eea6b20f0d9fbe-4b80a
From: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>
Cc: tongzhiwei@cmss.chinamobile.com,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	dm-devel@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] block: warn about and reject a sub-sector discard granularity
Date: Tue, 15 Dec 2026 15:47:36 +0800
Message-ID: <20261215074738.1133-2-tongzhiwei@cmss.chinamobile.com>
X-Mailer: git-send-email 2.45.0.windows.1
In-Reply-To: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
References: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A discard granularity smaller than a sector makes no sense: the
discard alignment calculation divides by the granularity in
512-byte sectors, so such a value shifts down to zero.
blk_validate_limits() silently replaces the value, which hides
the producer bug, so warn about it before the value is replaced.

blk_stack_limits() has no equivalent check, but it also receives
unvalidated input: dm_calculate_queue_limits() applies the
target's io_hints() callback to a temporary queue_limits and
stacks it directly, and that is how the since-fixed sector-unit
chunk size of snapshot_io_hints() (commit d7216d7be2bb) crashed
with a divide by zero in queue_limit_discard_alignment().
Because stacking takes the maximum of the two granularities,
the bad value has to be caught at the entry of blk_stack_limits(),
before it disappears into the combined limits.

When blk_stack_limits() returns -EINVAL, dm_calculate_queue_limits()
must fail the table load instead of printing a warning and
loading a table whose limits do not reflect the target.  It
already returns -EINVAL for invalid device areas, and its
callers, dm_setup_md_queue() and dm_swap_table(), propagate
errors unchanged, so this reaches the DM_TABLE_LOAD ioctl or
the table swap.

Link: https://lore.kernel.org/r/20261120103040.610-1-tongzhiwei@cmss.chinamobile.com
Tested-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>

Signed-off-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
---
Changes since v1:
- move the notes below the --- separator and shorten the
  commit message, per review
- use pr_warn_once() instead of WARN_ON_ONCE() in
  blk_validate_limits(), because unprivileged input such as
  an UBLK_F_UNPRIVILEGED_DEV ublk daemon can carry the value
  and must not be able to trip panic_on_warn
- return -EINVAL from blk_stack_limits() without WARN, to avoid
  triggering panic_on_warn
- add runtime testing

NOTE: this commit is reviewed and worked by LLM and human.

Thanks to Christoph Hellwig for the review and the encouragement
to work on this issue.

 block/blk-settings.c  | 13 ++++++++++++-
 drivers/md/dm-table.c |  9 ++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/block/blk-settings.c b/block/blk-settings.c
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -439,6 +439,11 @@
 
 	lim->max_discard_sectors =
 		min(lim->max_hw_discard_sectors, lim->max_user_discard_sectors);
+	if (lim->discard_granularity &&
+	    lim->discard_granularity < SECTOR_SIZE)
+		pr_warn_once("discard_granularity %u is smaller than a sector\n",
+			      lim->discard_granularity);
+
 
 	/*
 	 * When discard is not supported, discard_granularity should be reported
@@ -783,13 +788,19 @@
  *    ensure alignment with the bottom device. If no compatible sizes
  *    and alignments exist, -1 is returned and the resulting top
  *    queue_limits will have the misaligned flag set to indicate that
- *    the alignment_offset is undefined.
+ *    the alignment_offset is undefined.  If the bottom limits contain
+ *    a value that is invalid outright, -EINVAL is returned without
+ *    touching the top limits.
  */
 int blk_stack_limits(struct queue_limits *t, struct queue_limits *b,
 		     sector_t start)
 {
 	unsigned int top, bottom, alignment;
 	int ret = 0;
+
+	if (b->discard_granularity &&
+	    b->discard_granularity < SECTOR_SIZE)
+		return -EINVAL;
 
 	t->features |= (b->features & BLK_FEAT_INHERIT_MASK);
 
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -1781,6 +1781,7 @@
 	struct queue_limits ti_limits;
 	unsigned int zone_sectors = 0;
 	bool zoned = false;
+	int r;
 
 	dm_set_stacking_limits(limits);
 
@@ -1836,7 +1837,13 @@
 		 * Merge this target's queue limits into the overall limits
 		 * for the table.
 		 */
-		if (blk_stack_limits(limits, &ti_limits, 0) < 0)
+		r = blk_stack_limits(limits, &ti_limits, 0);
+		if (r == -EINVAL) {
+			DMWARN("%s: target '%s' returned invalid queue limits",
+			       dm_device_name(t->md), ti->type->name);
+			return -EINVAL;
+		}
+		if (r < 0)
 			DMWARN("%s: adding target device (start sect %llu len %llu) "
 			       "caused an alignment inconsistency",
 			       dm_device_name(t->md),

-- 
2.43.0


