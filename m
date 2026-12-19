Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797657069;
	b=FHWhkfYZ2DMS6dGQVqPqOQLnPAW50SWm4CFdNJRCWRggvfL8qK1edf+IaHIlNKIPWSkI
	 0wimlmVwkN3/JmmHCkwfFQlexDWaxHVSQg25sSC+vVvCNR4XznEP1ea3bfM+QiYCm36CI
	 8/89qYU/3f71fXFmJ1QvHdJtWr85ArQH5Oe9wF6/kLrwd2WYomHNQFq0hu81GvPQfDYEZ
	 7AgDOpeNwQyepESBYPt+XWU9p6U2EzRQPpzDg23KXKmC6Xs73BektO3FoHcRUCoeK8UV+
	 YSKGxsAImA7OIQaF3JVmKfgnMI1tMQJSrQzrPOtLrqA9zo/p1h0CWmMyvK/58hbFuMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657069;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GHG01uRvXMj6vG7Xom/rsZMETxg2r9be4WPfP70Fmes=;
	b=OZ5mVc/hKw4xNzGfDbZAHegtdfkBpEttu1X5EX8/xuPDZ0GC5Dm5mzcIuVF2v4l/z1gS
	 ukiu5MfzT7N+WH7GmKBJ2M1BdSqCQwQcdUmfn9hksYHgY0LqUQQjpxjJJyBvpq84TEPR7
	 7CN5L+dfSzNkYMuewHdwQl5VvU/IQzEwVEsGTXqJ5SpFSym+ne9bd0lIXizjtobPkKiCw
	 MLgZfXvGvQphk65ftxovcAQEXQ9rM4zCy45yZvdr7fkb8BmTwx/1wVtM1WNR55q1E1z5A
	 YLpapuqLVyBM5ZbarGNSpEOXzLOLMM3qkoCn/ViK/4fDiE7PAKmUEySmmujG9o/7nCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BptZN3JN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7A1606A338;
	Sat, 19 Dec 2026 05:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BptZN3JN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797657069;
	b=psk61o2eBSHA7GFAEwHEJSIjMnO6V0ibxIFc7+FPqJSaDibgYBam/QTAM5yjNjKikVHE
	 zCghnWANuBrEBthav7bxd5c1RhVXd9lcVtxl6ogRkzRiBizhexp1dGmzW/F01mV59G6Nn
	 K9ClIX7uxAy8kBL7Wq0a7cDnt3059ce0eZVKqZ+n5VQAi31eic5Jr3V5ya5TRTsyqeVdw
	 M42LWZhGY+HVBJzRu6NulUCnJJ5Iusj5Yf/dTFtoSVwMf5Pckhuun47EDgEOrtRM16ZeT
	 rx9cCrilifF/KEW7kVcAUSMHzcgPHEYWKIeGFcdIYaJio9IDqqJIMKjOBtH4KFIPVhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797657069;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GHG01uRvXMj6vG7Xom/rsZMETxg2r9be4WPfP70Fmes=;
	b=O0GRLwcyKGXGUe+sAaPDsizKlyJ8W3nYK3plb+//7dxHhvAe3s5LtbPBzH1MeowQ0y5Q
	 sbJ9BxStJ/JqTNyDbGb/0i21rhZmnEcJBUogHP6DLTdxURyBemhS2W6IM7Qi/5ePXFFX7
	 wga/ACTWfGOuyIqzyt0KYe7GujRBRqxjRkq1N3MjY6b5wEW0ldDpq1znDppmL8mcopr3D
	 iDut9eh1bB1KV5y4t6IuwqcpAM0Uze6O9oYgZXz8wsF06cpLjGHUnTm2No1GnF35F1Ge0
	 I9N7gKukj2WiR44mTq5zT5IpFHx1Z1mwLiMnysRqZlqYsp1ZYSJBW4HabSOR3qllNSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 666711F000DB;
	Sat, 19 Dec 2026 05:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657069;
	bh=GHG01uRvXMj6vG7Xom/rsZMETxg2r9be4WPfP70Fmes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=BptZN3JNXRv6eKh+ZNf+1NEc3kIiNx+UkPUAcISqArcQb8OcM4YdtSxEHJafeWDYL
	 yuOEtnLuJ7/don++FpmOQbn6jkuM3NSr4Z2O5AzmoqNkQ/zBBGjrvMyv6LaRfGnqIg
	 FH6eRlxMy0TGlG63ytuciXEebpb/jyVOElRBwqrfb6Uj2ODUfEndJFzReAxJQzzcoD
	 CPmKjkdUYGmCHnlud65vlAk2s6rMwRPFD62TqFNZu1Gr5Wf223E5RE+LJro3BXyLRV
	 WWd8K/lwtFngAdSj1iW84EgPuNV6Ju6tuXyZvXiZmQXIHRhw3NNM+De5yPAmh1s1Zd
	 RbL4I3vbV3buQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E82E7556DF;
	Sat, 19 Dec 2026 05:11:07 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Kees Cook <kees@kernel.org>, dm-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 2/2] dm-integrity: reject dirty bitmap and skip journal
 replay in inline mode
Date: Sat, 19 Dec 2026 13:11:04 +0800
Message-ID: <20261219051102.505-3-luob87709@gmail.com>
In-Reply-To: <20261219051102.505-1-luob87709@gmail.com>
References: <20261219051102.505-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797657062; l=3926;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=pnCVm9/68RVIDQLjSOCLXYjC49SzPGW3RKNAJP9d01Y=;
 b=1fojyVV6VDupdVcLpyiLtoFqzNnAlhZPHLAh/cIxZiSf7tK6mmEZTu28bGeAoXhSjKftR3KTE
 5CxOsi+cmD8Dfxo0Tb3hiELanxQJUWAIXMyCrWPRy35k3UpPTKaIpr3
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In inline mode ('I'), dm_integrity_ctr() skips create_journal() and leaves
ic->journal as NULL with ic->journal_sections == 0 and
ic->journal_entries == 0, while ic->n_bitmap_blocks and
ic->journal_section_sectors remain non-zero.

However, neither dm_integrity_ctr() nor superblock_changed() rejects
SB_FLAG_DIRTY_BITMAP in inline mode.  If a superblock has
SB_FLAG_DIRTY_BITMAP set (either at constructor time or modified while the
device is suspended), dm_integrity_resume() calls rw_journal_sectors() to
read the bitmap into ic->journal (NULL), causing an immediate NULL pointer
dereference:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:list_get_page+0x74/0x1a0
  Call Trace:
   rw_journal_sectors+0x249/0x580
   dm_integrity_resume+0x60a/0x2040

In addition, when SB_FLAG_DIRTY_BITMAP is clear, dm_integrity_resume()
calls replay_journal(), which only skips recovery mode ('R') and not
inline mode ('I').  If dm_integrity_failed(ic) is set (for example, after
a superblock write error in dm_integrity_resume(), such as when persisting
SB_FLAG_RECALCULATING on a write-failing disk), replay_journal() jumps to
clear_journal and calls init_journal(ic, s, 1, erase_seq), which accesses
ic->journal[0] (NULL):

  device-mapper: integrity: Error on writing superblock: -5
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:init_journal.part.0+0x165/0x6c0
  Call Trace:
   replay_journal+0x1f2/0x18a0
   dm_integrity_resume+0xbd9/0x22e0

Reject SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() for inline mode, treat
SB_FLAG_DIRTY_BITMAP as immutable in superblock_changed() for inline mode,
and return early from replay_journal() when ic->mode == 'I'.

Fixes: fb0987682c62 ("dm-integrity: introduce the Inline mode")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v4:
- Update commit message trigger example from superblock read error to
  superblock write error (thank you Kees Cook for testing and catching
  this).
- Fix inaccurate ic->journal_section_sectors description in commit
  message.  No code changes.

 drivers/md/dm-integrity.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index 23fdcb1..cbb67de 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3636,7 +3636,7 @@ static void replay_journal(struct dm_integrity_c *ic)
 	bool journal_empty;
 	unsigned char unused, last_used, want_commit_seq;
 
-	if (ic->mode == 'R')
+	if (ic->mode == 'R' || ic->mode == 'I')
 		return;
 
 	if (ic->journal_uptodate)
@@ -3881,10 +3881,13 @@ static void dm_integrity_postsuspend(struct dm_target *ti)
  */
 static bool superblock_changed(struct dm_integrity_c *ic)
 {
-	const __le32 immutable_flags = cpu_to_le32(SB_FLAG_HAVE_JOURNAL_MAC |
-						   SB_FLAG_FIXED_PADDING |
-						   SB_FLAG_FIXED_HMAC |
-						   SB_FLAG_INLINE);
+	__le32 immutable_flags = cpu_to_le32(SB_FLAG_HAVE_JOURNAL_MAC |
+					     SB_FLAG_FIXED_PADDING |
+					     SB_FLAG_FIXED_HMAC |
+					     SB_FLAG_INLINE);
+
+	if (ic->mode == 'I')
+		immutable_flags |= cpu_to_le32(SB_FLAG_DIRTY_BITMAP);
 
 	return memcmp(ic->sb->magic, ic->sb_copy->magic, sizeof(ic->sb->magic)) != 0 ||
 	       ic->sb->log2_interleave_sectors != ic->sb_copy->log2_interleave_sectors ||
@@ -5312,6 +5315,11 @@ static int dm_integrity_ctr(struct dm_target *ti, unsigned int argc, char **argv
 			ti->error = "Corrupted superblock, journal_sections is not 0";
 			goto bad;
 		}
+		if (ic->sb->flags & cpu_to_le32(SB_FLAG_DIRTY_BITMAP)) {
+			r = -EINVAL;
+			ti->error = "Corrupted superblock, dirty bitmap not allowed in inline mode";
+			goto bad;
+		}
 	}
 	/* make sure that ti->max_io_len doesn't overflow */
 	if (!ic->meta_dev) {
-- 
2.43.0



