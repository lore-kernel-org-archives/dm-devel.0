Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479884;
	b=Ppr19uL/6wQrSdjIJB+qjC9nUgGLQxPpje2ARUhYTgJNclU670upFwL6ETX102iASI7I
	 MgmgkRkiqH0N1aPWTuMbADnOWJGHmkSzFYEDO8KWjBTUsYO4h+jQe8QBKGmNd584yFDMZ
	 as1Ny0IGfs0jbb/tHJEywBQrkOwwuLoyFXrMPysA2wImhuu/+wpTJvqUqPYJsLpVSK52i
	 YoKhOE/nirMGD5GzBiTNnPWw42KyAN/v22DCXyK3JQXx2KeZP7TLXqcVHM1uKxOstc2dM
	 MXCDQusMQmI3ovpJdbvAADSmEWrBiTLwkCxqK3ipMZ34937BGleCOUy+bqSoF8bK+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qiUgGlUbprgFpuQ9gfZOXTg788z50Z8rz9uBI9Ry8J0=;
	b=Tty2ZeuRwaM4vSqAJGDKrFc+eS1ilElsuTbTEc7qUjpv8COEalEHJJY70+4ihHWwvw01
	 mdcbTRP0yVeqYlbPrNWO5FCHG/qtzHq6IPVLGn1R5TToiIc7XDPtT5B9L6gGWIX5vF3Uu
	 wUlGSb7hpdfVh0gqW0TtO4CxD8uoOgnJObq4BOqC6AsXjRxZUOtWSHDUIbxFlMPC1Pofv
	 QqoA0fwtk0UyzzgCZOoRplfCfFHwq5zJPsjsuXBt0pYBBkFB6A2YLPA9fWzFwMgJw68fo
	 xj3C2AoxMi4dpfUSLW0sxvjDleK+G92v6H4I2yaKZb1i8pZjiZ1N1aZwzrt9TaOxDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhF5GGs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D14606A684
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 17:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhF5GGs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFFF1F000D9;
	Mon, 28 Dec 2026 17:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479884;
	bh=qiUgGlUbprgFpuQ9gfZOXTg788z50Z8rz9uBI9Ry8J0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AhF5GGs3GTKEGnlGS7Rqh5CQyiQs3kAXXiRqqOJ35RKfD72niIr4EGEzzNSUi1KBw
	 ZCS7+DPVMY/Tu9/wX2cohMQIm6qbHSJrKM/8IeuvOKC9+bCzSizut0SdJpwAKLgZWv
	 UlB3lUD7lpyk8VclAC+wAbMtSUBGuGBhN0Nu9CCoj9qQMdAnyp6/EJgWa3Cdvb2B6F
	 hL/PS221WlgK+qLtN0IEIpdQ0MRp+44ODgYBd45380hzZEaPvjvfWvVn5CWv8KHldy
	 OeVQHACaKUDEWDA2KxS18wZ9v/kgSeEyXFFJnEPKcSFjx70Q7iPa+10OCJUfCB358h
	 1O6HAbcc04XKA==
From: Sasha Levin <sashal@kernel.org>
To: Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Joe Thornber <ejt@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 2/2] dm-bufio: don't call cond_resched() under a no-sleep client's locks
Date: Mon, 28 Dec 2026 12:44:41 -0500
Message-ID: <20261228174441.506698-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228174441.506698-1-sashal@kernel.org>
References: <20261228174441.506698-1-sashal@kernel.org>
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

__cache_iterate() calls cond_resched() after each buffer. For a client
with DM_BUFIO_CLIENT_NO_SLEEP the caller holds the client's spinlock
and the iterator a tree's rwlock, both taken with bottom halves off.
When drop_buffers() finds a buffer left in such a client, it walks the
lists to report the leak, and the report is followed by

  BUG: sleeping function called from invalid context at drivers/md/dm-bufio.c:793
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 421, name: dmsetup
  preempt_count: 402, expected: 0
  Call Trace:
   __might_resched+0x33e/0x490
   cache_iterate+0x109/0x2e0
   drop_buffers+0x36d/0x4d0
   dm_bufio_client_reset+0x12/0x30
   verity_postsuspend+0x80/0xe0

The previous patch removes the cause of this report, but a buffer that
is really leaked still gets here.

Skip the call for a no-sleep client, as lru_evict() does.

Found with slockdep, a static lock-order checker.

Fixes: 450e8dee51aa ("dm bufio: improve concurrent IO performance")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/dm-bufio.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-bufio.c b/drivers/md/dm-bufio.c
index 5d719c8b681b8..a58d980df4132 100644
--- a/drivers/md/dm-bufio.c
+++ b/drivers/md/dm-bufio.c
@@ -790,7 +790,8 @@ static void __cache_iterate(struct dm_buffer_cache *bc, int list_mode,
 		case IT_COMPLETE:
 			return;
 		}
-		cond_resched();
+		if (!bc->no_sleep)
+			cond_resched();
 
 		le = to_le(le->list.next);
 	} while (le != first);
-- 
2.53.0

