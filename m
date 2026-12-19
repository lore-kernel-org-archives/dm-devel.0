Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797657069;
	b=hjHs6CxwNQSX5AOcYIPuFju//bpXC9+VPet5xV97f9QE8r3loR7WZAjn7TujUZEmYSwI
	 6/2WKwozyvduM/fHpqMHP4MIuN8GalrWFv8zr7WuZXPUWKSi+EWtHB3O+5JmFuEVhQejg
	 jEaqf/xCNyHaKlEWw3RZnVqs5R+DrZR0/lqGrCDooLl9dVvmvuWKdh9Z5Xo6UnJkkn/lb
	 3iIvNSQtv8qF/EUPxqhi611vsbOOJZVxY0tsAzaLfjzs4xCQJMG1a7gPCild1hehBPVF5
	 vOBpHoy/12qN2iddyDY9WkjHXarVgFuYy3bitKjaFFclI9YBoKPKlCGqi8vIRce0qog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657069;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rrngae3Padb9msQd8GO0z/vwgAMV2A5asXYIzJH1Lp8=;
	b=sZH0rDWbMSIfjtBG6NFVmXhjuBoPfnnnGevpcKyQJMu8jxPNFYTssPj2Jr4wfw2SR7to
	 YxXcD5gQGEpnVLLSAMftVC2j9b+mJesNb1JFjTG3D3xHWZXR9WH0UBJ1aBRsGGf7ikIzk
	 6cvV5JhiVf7cJNw9/+oLjiAP/vqjz2Bhv8I3ZB5xgF6lhgBS4IfbkZvGlO8I0JMOIZmus
	 F4fWI93kuV71abEWh/BD2isZ+qydMp5fDWz1BTQHSWzxOElh/Fcf6/FmLaju7yWOVtPT+
	 jmv5vSXHYB+f4jf7ri8dR0p4PnlGVkNhRaKwX4ffbfO2EuU6IngALRD1nym1e0SmshQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSfggBIZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B22606A32D;
	Sat, 19 Dec 2026 05:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSfggBIZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797657068;
	b=q5hjS5y3thOMhKRfuO31J1zdtlwy8CS6SHApzN3bwRzrtVLwqwaa+V69PB6XoUiI4pFX
	 4LsgU63xN5W9yxwW/1STFvnz45vrIRM4U4lesM7QkEUFdTpeIeiSFYogpwCh7jMymgbUk
	 qVU1X6P9kt9QKuRBDUfux5CNMxn9rXo5dKHqdsc/MSvhjvYZY3iGQ9L2EUDMBx4A6Ldyt
	 6UaS26z0xFl7zcNwIjckJzXSfUAPXIZfSQDEWCEwpvrwV00fW6OfPjG6ljI+oSexSy3HG
	 9mGXskQ9eWlhZEVMZ9qp8PsB2gYZAeQKkNFgRuTkxOYJlgtbhgNN/IFfPqeH0ULxcWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797657068;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rrngae3Padb9msQd8GO0z/vwgAMV2A5asXYIzJH1Lp8=;
	b=I24UofIKoDH1gOWtoCE4Be8QXpNvFMoUF8ClgkpKVYvQwVDVEBzZGyLkMgFx//V4LSDz
	 SMRvhe3bOYEx2bDNseqlxw9r8vaTLXKWjZXDMAYpp4BwVVf02BDHaZsu5Pd7SY+2y/n3p
	 moLjELNXhcYKZ4xlKS9CVOoyIwiyYw/lcODVFaLuwFtXNbF2VNUvT78LuJNBEthZZwns0
	 oHsm+UoRQ3sVucIV/D5cOvWGxp7JkbKW2nYPBNSjl2eOLZlWY6Rv66cLt12ago4TLCzAZ
	 Qt52CBZLMp6Mdr4wpKDSL70hQdzXfDIJM9mhK5FGFVt2iBabXM3pFISt+aQxEt5ImqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D8BC1F000D9;
	Sat, 19 Dec 2026 05:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657068;
	bh=rrngae3Padb9msQd8GO0z/vwgAMV2A5asXYIzJH1Lp8=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=BSfggBIZpGHbfFxqjs+IQmBgAXVNXMQHsadP/CkFF/09wjEb4ze+hop0HJGCp812e
	 Ru5eN7vPmMwbPS1FICC7VYAktwQHFumiib/4/HIUt7wMbPH+JB/341KTnjpF+A8aFj
	 godnA+4kfqp9oCKABRN/JYYrRhJnQeIwZr76UMfalEfr+KXcczZaKb79Ios1NqCx4e
	 +lsWtYEQw8L+Afx0/P1i2jenWvDp4QbZPNpjZlUKYvA09UC3PkPHSwQ3Ke9dVLoVAe
	 kUWmfm7e0+NabfmOSnDunmODAIKF+3M/OXz0AR0gO8H6mFhWVTgVVrvbhwlx8kybZz
	 f3mtOcf8itX7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 723B3556DB;
	Sat, 19 Dec 2026 05:11:07 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Kees Cook <kees@kernel.org>, dm-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 0/2] dm-integrity: fix superblock validation crashes on
 ctr and resume
Date: Sat, 19 Dec 2026 13:11:02 +0800
Message-ID: <20261219051102.505-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797657062; l=2380;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=tpzCQ7uX3gyYQ967mx+xBQn1LsOGkr6hAOS/uB2gGvE=;
 b=NZccI061AeZAm4JO1if+Wnuo3q119jSZCk1qJ8p3gx64roObFNf8wuGdOoR13ujaUx7PfReji
 svVXNxfRmNMCpBkqCBxCWlyNfyiH/GuNw4NCpDjuhLkls+bFpS77FD9
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series (based on linux-next) fixes two superblock validation crashes
in dm-integrity that can be triggered by a corrupted or modified on-disk
superblock during target construction or resume:

1. Unaligned sb->recalc_sector when SB_FLAG_RECALCULATING is set with
   block_size > 512 triggers deterministic BUG() crashes in
   add_new_range() (via integrity_recalc() / integrity_recalc_inline())
   and in block_bitmap_op() (directly in dm_integrity_resume() in bitmap
   mode).
2. Inline mode ('I') leaves ic->journal as NULL, yet fails to reject
   SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() and superblock_changed(),
   triggering a NULL pointer dereference in rw_journal_sectors() on
   resume; replay_journal() also omits an early return for inline mode.

Changes in v4 (addressing feedback from Kees Cook and Sashiko):
- Rebased onto linux-next.
- Patch 1/2:
  - Extract dm_integrity_recalc_sector_unaligned() and use it in both
    dm_integrity_ctr() and dm_integrity_resume(), closing the
    SB_FLAG_DIRTY_BITMAP + reset_recalculate + disabled-HMAC gap in
    dm_integrity_ctr().
  - Run the alignment check in dm_integrity_resume() before sync_rw_sb()
    so a rejected superblock is never written back with
    SB_FLAG_DISCARD_KEYED.
- Patch 2/2:
  - Update the commit message per Kees Cook to use a superblock write
    error (rather than a superblock read error, which superblock_changed()
    now skips after commit fc79aeb86a2c) for the replay_journal() NULL
    dereference trigger.
  - Fix the inaccurate ic->journal_section_sectors description in the
    commit message (no code change in Patch 2/2).

Changes in v3:
- Patch 1/2: Skip recalc_sector alignment rejection in recovery mode ('R')
  and when reset_recalculate resets recalc_sector to 0, and zero
  ic->sb->recalc_sector in dm_integrity_resume() when merging saved
  SB_FLAG_RECALCULATING onto an on-disk superblock that lacked it.
- Patch 2/2: Unchanged.

Changes in v2:
- Patch 1/2: Handled saved SB_FLAG_RECALCULATING flags in
  dm_integrity_resume().

Bin Luo (2):
  dm-integrity: validate recalc_sector alignment in superblock
  dm-integrity: reject dirty bitmap and skip journal replay in inline
    mode

 drivers/md/dm-integrity.c | 49 +++++++++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 5 deletions(-)

-- 
2.43.0



