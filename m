Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496022;
	b=mBjx2WN0HdwJtPRrSW8U+mvpFNebEAvugQ9UYXiw3jL45q8gV09ohp114cL7fWkQ5TLP
	 7Jdu+DX1S2eFN1RT9h+nZKWw7+1fpxDVL8+R5j1khR3onV/yGyt0+dehMTMfBnK4cypKf
	 FrvXcdm5esi9TJ9AayDmYxKv2p13CYdl1vhszLfofBgE/YF5uFDy7UYbB67nmO5JHD0YE
	 oSa+6cFaLn+DgHKIA025DEMlzvSjKVDRDWrXKWaXtjf8aNH2okF3w9JurPzGpT4BdrLZr
	 GNHT9aOKTYn81iYL4JA2RkE6blK3tG+1IZPmb1eA0xHbZg6IIF13hqmAJC6PHIze8vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496022;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0ZsNlSkKsUxiu6RrVSg08n5HHLI4hoXjOTdiqCbv2tc=;
	b=vH76lHd7Fyv+xRdQSesTwl6hkJF3SQfQfE9NxcCQqmKFyVt/hTNSvCiyjtKSOuFKo165
	 CzKFglk7MvAvPCFlSsBhd/y8+xyQn8AqrvQEnEDvqMa5keVhSg182qdRg5YlQtAoM+o/L
	 wOmJutYKy710g8ZprvHQiZ1V2JD4toLfDKnC1gf7lM4z5dGJaOTBrzAeMQVM/R4rAH85p
	 N+ql53jJKqhFS5YvY0FiY722/hzTQ0JWy89depXtmjTZahZBQXhD0+dqvSxKDWzGEiYNq
	 wgnXRuMnmizo3m3ll1d9r1IGNN3dRiMEgE4esPAJ1DtK7gOKqeznV3wNS2zdf7f77xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq+klLPP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195CE606A31D;
	Thu, 17 Dec 2026 08:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq+klLPP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797496021;
	b=pqqG8UJ4ua4Y08yJhEWq6xegFpAAe9Nn1u8uRyeSomUvbHZK+tRzbH00ZDePhiexZSeo
	 2MbVH9tkrKKJBWPRxuaDig5Zn/QS+OSfHENdeyZ/wfgLjel2ZNjCoPZKb4jdwxhBPxrWv
	 C7Im1LiiNjSXZcShcE7jhmp9pf/uMf1CyWApTQhuzXlIPsr+X9IutkT40LLQg9MeVQMVi
	 VdgExxa4rDNEQsVDRRtV8y/wC1uegZNuhi7uySjm9/h5fOXpUmp2lD0pMFBh0v9zhjSaD
	 a3SOrS3isE9USzhfiuXhr/taEZ1nAtr8nTb7jV5fmKgpM6TlJ0hAzH249kN8CMVHZeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496021;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0ZsNlSkKsUxiu6RrVSg08n5HHLI4hoXjOTdiqCbv2tc=;
	b=Qi8iIxMbuotpKz5Y7MueElbuargRMAlb7cYyBkyVaNpzyXvPOyLbCQ3xUoPVrz3k6zWo
	 8dy0hYWRzVU0EOsuihVt1sg5eCPCHNh19UZj/is+t6K0H0scahjzjm+VkMBMN/T/PY4Qg
	 KWnjsxtQ99vtsJUAzJtqte4dmA6B+1ZHyfPRAmN/bOUjacRKankfXviBVUpqaXheUxkHA
	 wJXhjdXSR5c5/tOgJdy+zHTFJZrqVVRde9cs4LJkjnvUjK8a2/WdR/08mnYWuSXqJU8ly
	 IOWA6A4t0+Hqxpr5csd1hOzOik+5xRzJc52KBdW6NTd+feuSzsA/YGA4mmiuKXGjitw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E2411F00936;
	Thu, 17 Dec 2026 08:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496021;
	bh=0ZsNlSkKsUxiu6RrVSg08n5HHLI4hoXjOTdiqCbv2tc=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=nq+klLPPs3k/DuOuvw/IAC2Nd7JYvcYufWPud7Ez897lCInnaIJ5TnJmsYFXevAzd
	 BnzKbQ3JY2qi7S4AOXYRiXH6mdF3McXNnZxM6FU0Wl5KzY9M2USdUs7WARPjt/K8K0
	 ZM6omC8aVIE//fOvOW897FrKzAwr09dNViyEeNpJ/n1CAdeDrYTtbw/WRNZt4mByw/
	 B2mG04XrH/wL1a/uMgdIlD3FzQRx+xKiBZm6aiQ8B9khqoJuc+dJ7E8VwUNkyIrILR
	 5oR3lB64QUyiKey/i7SLXO25YvpWlp/GJfEMVvAx+VQYekuVpLVtIW75jmeJb29ViW
	 jbs2MuKyq9nHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7033954B1F;
	Thu, 17 Dec 2026 08:27:00 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v3 0/2] dm-integrity: fix superblock validation crashes on
 ctr and resume
Date: Thu, 17 Dec 2026 16:26:56 +0800
Message-ID: <20261217082656.470-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496016; l=1601;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=AnPJ1qASVCVdjeQFI812UupdYetS4IQzS4F/zsw4sTI=;
 b=kupHa+QkGyxgWSJAzu+SvGCc4csBZNx0fqWohvBPk09SM5jQFpoU3PSCROU3cbXyLfYC8PaKt
 xQQo4LxpI7KAXH4UPwoy++HgoxEnZHtTdk1ocjiJxerO+0m0Sx2wYfm
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes two superblock validation crashes in dm-integrity that
can be triggered by a corrupted or modified on-disk superblock during
target construction or resume:

1. Unaligned sb->recalc_sector when SB_FLAG_RECALCULATING is set with
   block_size > 512 triggers deterministic BUG() crashes in
   add_new_range() (via integrity_recalc() / integrity_recalc_inline())
   and in block_bitmap_op() (directly in dm_integrity_resume() in bitmap
   mode).
2. Inline mode ('I') leaves ic->journal as NULL, yet fails to reject
   SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() and superblock_changed(),
   triggering a NULL pointer dereference in rw_journal_sectors() on
   resume; replay_journal() also omits an early return for inline mode.

Changes in v3 (addressing Sashiko AI review on v2):
- Patch 1/2: Skip recalc_sector alignment rejection in recovery mode ('R')
  and when reset_recalculate will reset recalc_sector to 0, and zero
  ic->sb->recalc_sector in dm_integrity_resume() when merging saved
  SB_FLAG_RECALCULATING onto an on-disk superblock that lacked it so
  recalculate on inactive recalc_sector and reset_recalculate keep working.
- Patch 2/2: Unchanged.

Changes in v2:
- Patch 1/2: Handled saved SB_FLAG_RECALCULATING flags in
  dm_integrity_resume().

Bin Luo (2):
  dm-integrity: validate recalc_sector alignment in superblock
  dm-integrity: reject dirty bitmap and skip journal replay in inline
    mode

 drivers/md/dm-integrity.c | 40 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

-- 
2.43.0



