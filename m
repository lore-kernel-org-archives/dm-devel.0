Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847612;
	b=UafvyC7v7nbGPJGZPHOY6md/eow8nQMDGFQ8WnlJ4nEPCN7xhOyggO8TMDeDDBDiUsuW
	 g0ofLgLrfK7jvmj37ojrapUIABAeNi+LpaumXZTjP5VZSc/3zZm305qen/ni6l2MeFYnk
	 SCd6HRewKZiPNz5SSA0k4q8YMMsTj1L3sLyAQDfRYgq6/RMH4tCOrRgymR1cONzpNNC+c
	 Rxtp4UNt9f6wcagoqmTqpsGhRQL45U9zwSbM2i4xTO6R8PrIw74WMEX/bnojarGDTC3dM
	 4K4q6ETr6PGuzsULbD339mel47JQwaACH3HOBXSzW0A3LRYlA+q/sZ4sXE8X7T2XmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=MAr+3buuHKb7vaV+AHNvvFeVJV763xrEbDDctLshpIE=;
	b=FIZ2yR7v3iPQBkvNBykgkokZ+gVhTHRqKMLU8KpQP9D+qMF9dRJmsqo2BLJRuVyG12kJ
	 nO40wIidDD25VKlP/UYq9rLpNJC37m8Iabvc993MOepAJnoEnkIOpMng494D5VGaECL+L
	 uGnj+Z55AJLNQfOuFw+a93w50ZkUnwrPVA5GIF2gXVIDeC4Qmrp0TUMAg3OIAHoxaE2E9
	 ruP7jJ8wEQJWcEbinZvVw+osSxPTKdo6+XyTG4SCWWyi8jXugqQ097qi7wOmJbA0o+k8c
	 kcMz1h9HVqME+yl/vTE/M6d1ky+4KbWrB2nYFTIel/vP2LZKZ0i6NcsCLM0eWg+VyKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fkdC21La;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ABD606A31A
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 10:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ABD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fkdC21La
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804fb82ddeso5248160b6e.2
        for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 02:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847611; x=1798452411; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MAr+3buuHKb7vaV+AHNvvFeVJV763xrEbDDctLshpIE=;
        b=fkdC21Lap2GNaTpruMfKLHVh8uasRrvdmspiOAn4OwNIc2J/NxD8CuRNLJm+znKf2j
         pzMwa1kcmn3m43gZuRrzueVNoRSapUWPft+8r6tNCUqnxpRP9ZLc3WZQb540R3LlXiG5
         BXD9Wdpmqs+J3HBF8bYwbZEabG7Hj3IdxfIU2Zus7+d80qeUrTKLoRG8ZIGuCsVm4FaE
         ZH4lVXseqA3uVN0RnDePs7PGHu6tfzvE/ylAPeuPdQN6R3kiTk+2/SzeigJYow+BQI+h
         kYDOphebs+8Wf1vxBFwlINTB3RBcKLttU5wGlyDlKQ07Lfr6xNxuLVOOv1qt9e49yS/J
         Rf2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847611; x=1798452411;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MAr+3buuHKb7vaV+AHNvvFeVJV763xrEbDDctLshpIE=;
        b=0SDVcPnDTLMHf7Gc82rKoEhIpg4m536D5ngaR6lB1RIEtaU4LQAkz3uhPuxHcAuq3H
         GBlBVUNKkFx1oeAjnbP3AfZvnOmM8OOhV2rO/WJorU+x/EbZkGNMRFKuMmUf9pp6zy7e
         iNHe2nrQCqf0Nm2oe1/OfNYjwpaS6HOnbSmdr2q+yhh6XVvVMiZRyZyGe+oaZGK5XWy9
         dldsux0Fz9QHh2OhGb6Z9nM9cXQPkpobs3cWiuCF3xT2ettGBbtEQra0NWbK1a/ZCZuP
         +S9zoeoqLNxtbM1eZAnwpUgeXupY1TXs/7pl6a49c0aBVHT9HTsAlIAyrCtttszl1uxl
         o/9g==
X-Gm-Message-State: AB4q+uFV0y1gj0AYpcyhwPppToAMHuGzVopGmvbZ4CK/LbjbWIDvYXp/
	OEkzJbN8aUnkWesGwjEhi9Wf2ZzRRXgj547Jp5Jot6wSWOB96XaRJqInjkt3qwRFd9x6j031HeX
	gBFkQ5pbRlrBJvIfkpfWdVbhJhtnjYEEKEFChSLiMiFPXHamc/x1akYd7MpUUGWkYzrPJp9izbQ
	co7mradqYZqWuOVSEtdIrTWHUrbwI9fPi2umBFV9BbXt/UyYMxxkDjNFQfKnMN82lVjnnWdvo=
X-Received: from iliy20.prod.google.com ([2002:a05:6e02:1194:b0:54f:e642:a697])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4feb:b0:580:34f2:7f65 with SMTP id 5614622812f47-58542b0faa8mr5844803b6e.51.1797847611014;
 Mon, 21 Dec 2026 02:06:51 -0800 (PST)
Date: Mon, 21 Dec 2026 10:06:50 +0000
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100650.2132400-1-zhenwenliang@google.com>
Subject: [PATCH] dm-writecache: wake up writeback waiters after an I/O error
From: Zhenwen Liang <zhenwenliang@google.com>
To: dm-devel@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>
Content-Type: text/plain; charset="UTF-8"

After a writeback I/O error, the endio paths skip writecache_free_entry(),
which is the only per-entry wake_up(&wc->freelist_wait). Completions that
arrive after the error then drop writeback_size to zero without waking
anyone, so writecache_wait_for_writeback() (flush message, suspend,
writeback_all) sleeps in D state for ever. Wake the waiters after each
endio batch when an error is set.

Reproduced on next-20261218 in an x86_64 VM: writecache over loop devices,
origin dm-error for block 0 and dm-delay for the rest, two dirty blocks,
then "dmsetup message wc 0 flush" hung (hung-task warnings at 20/40/61 s).
With this patch it returns -EIO after 11 s.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 48debafe4f2f ("dm: add writecache target")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/md/dm-writecache.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/md/dm-writecache.c b/drivers/md/dm-writecache.c
index 6f977fb8c939..88d6c95f9b38 100644
--- a/drivers/md/dm-writecache.c
+++ b/drivers/md/dm-writecache.c
@@ -1808,6 +1808,14 @@ pop_from_list:
 
 		writecache_commit_flushed(wc, false);
 
+		/*
+		 * After an error writecache_free_entry() is skipped, so nothing
+		 * else wakes the tasks waiting for writeback_size to drop
+		 * (suspend, the flush message, writeback_all).
+		 */
+		if (unlikely(writecache_has_error(wc)))
+			wake_up(&wc->freelist_wait);
+
 		wc_unlock(wc);
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

