Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496022;
	b=luC2f2xJRHJpp7nTnsoZYWd8H0E1fLWZrSWbko/+BN9E5cLrUkUrDU2B0cwioDNqNL/A
	 VRLdm2wvztbzzMklj71Sdb1YAv5Nfczz6TMHDrKPQRDKX274OHMsxv9Q3+17BOUKMvBcY
	 rDxUUkl3jkuLEeO1ojmor2wKWQnC5TAYyGjYZoMHPtZ8b1HS2RImARW8wrwpSbYTlvef6
	 iRNTRFMuiJT4cfwklEeqgR5NUFKxeGoGRMYth7e/aQr+rf6AuxBbiRqqPWHUPiaQ7uFHE
	 y1jH3qqOW4AJjxBp2lxXOsQeA0yIKMymjoy1cBFtBMQ/GQcdLnsjmhYCyTZjWJPy8dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496022;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Nmev2VhNT+zQTcJbRQrHOJOKPCMlt0nzj/fJGMPyrl4=;
	b=2ZzTg2c12LERUtx4ZJaEY8o8r5JVDvvJAgdnOply0fNaHHmNURfsnBd/TowS5PsWVhHh
	 BjnagUd3AQOlKXPSUXPSF5P6IBLdkcUhCgrCsWkmyLsOQ6L02upC81TpRXdU6ZutKvuDB
	 vGapGY7LHQb+2gUM4taXxkNmmStigmvzE7h2iEbI8o5sRfMnQbF7WAPAbJYoJVoP8iFqU
	 Yh8P3wsw5WUE2h2pu6fRX51p+kxrQeeItI5cBR782dLkr7e2vWZlcr/1fESxium1spTT3
	 tp7xSSPYcJtOEfShDUQL1bPGlO442F4Y0lVLo1Honp54aKAGjcyBXB2Hm5Q/Umcx5Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUtgxzbv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A99606A332;
	Thu, 17 Dec 2026 08:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUtgxzbv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797496022;
	b=R/6VGMv1lVhr3N6JKkVrpn2CvWZzkqI6+8y1B22UGfpWw4i4RlrVnkrC4LcukXjMPXWg
	 klRrioZPNq/NEcHQbBHaMqKUP/7Hw4dY/jaq6F+JhdIeFGm7eytvDtXWs9Lcv3u/dEy4q
	 2JjscXUBHc4X6MkNDCrBuoauBXAjLG01BIM0KzvK/mzvAAyLma9ABXgOiU1yFkMKtGxqX
	 3r8yK6JKe6R6FqfHQQhRFcnAd/4+309ePgKDZh4QWQoP74tkZKsSNsoo1XxWG7+1uC10F
	 pc4yoSJd+CE19WuGXPSZ/d07pnms4mqXr+nhU3GjkgiINxoVwsL2Dpt/TbWd6bjLh5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496022;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Nmev2VhNT+zQTcJbRQrHOJOKPCMlt0nzj/fJGMPyrl4=;
	b=v4Y13WzbW1P3Y0xAvLVKJ00lxWQqAD5cU1lLYpQoD0mnQ/m4rMrauL9Zfg/2b6yKOS5L
	 cHSb8FKKDm+6ZMqmjqY1P+GXKzBeZxynkUM1CB/kt79u/HKzgwp+WLh8TE1+XnrSHj2xq
	 7Ea3LoRaYA7bXgv7W4GH26Ar6BfAu1mp5XYrCFSFN/mgocSCEUNDzh7yAJbxe9X3YZWOA
	 oF72fpb8Jh7a7sqw8nqmv5rABO1VD7CxN1g3HbpRhQF5qe/jbvBPr/sIRduDEHP41gEbc
	 nSjrWp7BUo74Fpz/Tyz/Yfy6XJSAEAnmAIUMTNAWVFoGADcZoTfqNoxxvOKHtH95h7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9A951F01565;
	Thu, 17 Dec 2026 08:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496022;
	bh=Nmev2VhNT+zQTcJbRQrHOJOKPCMlt0nzj/fJGMPyrl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=NUtgxzbvvDHajDZw401/fTnediQaP/nY1qMuwKfaH8gqecMLidoH5EEPwNBewLr5d
	 LBdC0I5vIRzqO2nBdMO92E5XxFe44DBuSMsUBLU/ernM/qDXBXpQP+fC7pk7iuDJA3
	 u+wcvaDYnXGh4mwG0+jXGenjs6eAFo1WlvPbWLnpD98Qdb7G0ht6feiT3h4zr9bGoZ
	 pr8OuzLgVEBGA4tEPC2pUWcKA7xKVI2MB12dKyDaxB6Hmf6gkbNHJtDl+Oju1blo3s
	 bkPpDorkvrEFWidyjfl+ePJCQpdXyKvi72Z/sBONzNqHDPMf4efTWCVYqRKalOEK82
	 ujwhffV9dbVDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3365F54B27;
	Thu, 17 Dec 2026 08:27:01 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v3 2/2] dm-integrity: reject dirty bitmap and skip journal
 replay in inline mode
Date: Thu, 17 Dec 2026 16:26:58 +0800
Message-ID: <20261217082656.470-3-luob87709@gmail.com>
In-Reply-To: <20261217082656.470-1-luob87709@gmail.com>
References: <20261217082656.470-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496016; l=3282;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=hKt/X/sqOFAjQLqr+JjsAtPaENFVAYQeNssxgrp/+WQ=;
 b=G74h5IVz1uAoekSlCAYBOGwvQ9Sc0ghbGZ5vpOvyam/Nk6TLUoJ7DloMB+H4pwdCAv+8fFBuo
 G988kWVJsRQDEstSFJejWhqpZkqasIHiGcbbRTrJxbvUtjqwS7SbMnp
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In inline mode ('I'), dm_integrity_ctr() skips create_journal() and leaves
ic->journal as NULL with ic->journal_sections == 0, while
ic->n_bitmap_blocks is still non-zero and ic->journal_section_sectors is
JOURNAL_BLOCK_SECTORS.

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
inline mode ('I').  If dm_integrity_failed(ic) is set (e.g. after a
superblock read error), replay_journal() jumps to clear_journal and calls
init_journal(ic, s, 1, erase_seq), which accesses ic->journal[0] (NULL).

Reject SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() for inline mode, treat
SB_FLAG_DIRTY_BITMAP as immutable in superblock_changed() for inline mode,
and return early from replay_journal() when ic->mode == 'I'.

Fixes: fb0987682c62 ("dm-integrity: introduce the Inline mode")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/md/dm-integrity.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index 09e98e5..cc8b682 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3636,7 +3636,7 @@ static void replay_journal(struct dm_integrity_c *ic)
 	bool journal_empty;
 	unsigned char unused, last_used, want_commit_seq;
 
-	if (ic->mode == 'R')
+	if (ic->mode == 'R' || ic->mode == 'I')
 		return;
 
 	if (ic->journal_uptodate)
@@ -3879,10 +3879,13 @@ static void dm_integrity_postsuspend(struct dm_target *ti)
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
@@ -5291,6 +5294,11 @@ static int dm_integrity_ctr(struct dm_target *ti, unsigned int argc, char **argv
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



