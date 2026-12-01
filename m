Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132646;
	b=vUTLGX9a6JZia2INyZqWumdMOCf6FX3b0FGzqlqiuVnAyaFgN19VKKQ0dY4Uq0qpO29w
	 Y01l4VxvbziKePzBCMsWTGw6rWJKMutCQl2xy63RTUdLMXL/84Cmy9TTetSXW1FkV3KnV
	 JjJSjy/zONChPc/TXMctvAsVdovC2NURyJBP4RYa2kOVfYp/6mQxzfNoD9nWYQcuj1cCx
	 1zrQ5xhtqMHzgOXdZHQ85EHnotEyjDl96n2DyQFNW86eBChUwINHNgEnXAui/rKs8z8LP
	 s4Ab4C72OKycnBizYkUr/MFxwxuM1XhlQG+Wki1ZfBJOIPiLQfNyuAbaFXkNzEmCAhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132646;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
	b=hRQTwXvoJOV1gZ9toZ0ivVui2N5Xob8onnWeII4jvRCbT+JCvOEtPRuKZn4KKAbhnSC6
	 HnHzeKna+fIbQyI5J23suO2WirhZeVqkR04BA+7u+dLc2UZbnwd643qJ61p12+pw2NrEi
	 Ol8v6a2H1B4AOH8KyxT0tEt+UP57U1WKpefWBI9Kt0yjoVXo2VicudazlOSXfXL2LI34H
	 0wUpChyjs6Fie1lYpCTmrpjbbOyUPqDEcH5YZU9c8P/MPjxIiZ2790VRU5iocGgclPtfg
	 VtIvK35r4vNs+9/LDHCn0dS5GaUDK+YxgCwLjiLeVEW0KS9jCjUpI6VBsTB/4X18gFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g+QG7Hfd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2A7606A33B
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2A7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g+QG7Hfd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132644;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
	b=g+QG7Hfduuw09RYoV/SSho5tv3Ryvk6QHwmiA+wvCPTps/ZFiJ6KtWVRqxpIAn2njGhqNX
	9H1Fqvb71h2t+eH5lbpSIKuo92wIsfckIGfTc9GPgLBK5L2mGVLjiaL+U3Y8bYK+OJhOum
	YngZfxvlyIV6cvAHIrZ4HpBdBarq9Qo=
X-MC-Rep: binary re single
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-niliREW9PfiiySkBSl34Mw-1; Tue, 1 Dec 2026 13:44:03 +0000
X-MC-Unique: niliREW9PfiiySkBSl34Mw-1
X-Mimecast-MFC-AGG-ID: niliREW9PfiiySkBSl34Mw_1796132641
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3adfca7c1faso48634921fa.2
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:44:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132641; x=1796737441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        b=Vas2kdp3M7MkTW4gc1gJv6RdOAMTuh0cMwPBe1SLz2Sxps3aBNx6NFUht1MHawsu5r
         I8R8mc7VBm6uOIf300dfFwUo2hqjTtsR4thqFiP9DpJ3NK6EaiX0RCY8bIAV33qKzPS3
         sRgG+fuD1+DTqrmL3WJXIJoCxCD7dIXRbXpBONKxxcub2P0UPu7bIVKlsNxvNydKI91E
         UIYknacQ3ErFRMhqaZx8ji00lkbFpf59BAMSxZjXsc0Nn+Ka3Y4BVRhZ/gk50gI7fscU
         BASLz3wc6TdZrV1Qv8kFI7sHXoRl8bVIWIPgsDbzEYGKnWmjezF9EVgZ6yZ31v0q0gdm
         gcpQ==
X-Forwarded-Encrypted: i=1; AL+hErFnKv4T4PV3zmjedmUKmKjqBYxXM9ow/8LeLyrqLKm2p/6ucFAynN305/4xsCEf7HAMImAaQAHxvw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/3rclGyK22dulsZfQUd+9z7dDFrOOzbT1WjA7F1cBjMlEjIUL7
	yCkEebSq5ZNKt+tlFEqK03GNqrYAQEERtiS9FdyVdBnRxnqOaiEa/BgvPrK52sKAJIcwumLYldC
	b5u7s+1Q3KUQti41rhKPBVY6nfnagum0K1fCIcy2R1DncWOl7p5bseuOjzM1ZqgCqX9uWm7dkfp
	qF9PhN7PnFH3Dby1c45itno+pAYRnvJSlSwA==
X-Gm-Gg: AZFdTZdbVwtYZ3xcgKsXQvcAhCQx1U7bWgcwo5geCE3qtQpSbY3T/9MBFYK573ZEBxy
	oCdH2FumwmO6flUpp76t2hZoOs0kz8xkd4yQNQE7lcId518gkuc+ISzskR/Gmkj7Oo8mnp5ni8e
	0dd/UIqRe52yrA83mcMrrdWIUsO9Xv48keKe9ZzYMBBDcA6AFK89C1jTeElTnQjUtaNu0GaeoKN
	+ns7FSOwiTw1I5bzT9ZsrGWv6z4pEqv1qr7Ue2VURGU5VknCnQ=
X-Received: by 2002:a2e:a98d:0:b0:3ae:7eee:15d2 with SMTP id 38308e7fff4ca-3ae7fa63ad1mr119760981fa.18.1796132641471;
        Tue, 01 Dec 2026 05:44:01 -0800 (PST)
X-Received: by 2002:a2e:a98d:0:b0:3ae:7eee:15d2 with SMTP id
 38308e7fff4ca-3ae7fa63ad1mr119760831fa.18.1796132641104; Tue, 01 Dec 2026
 05:44:01 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130182704.2728591-1-den@openvz.org> <20261130182704.2728591-3-den@openvz.org>
In-Reply-To: <20261130182704.2728591-3-den@openvz.org>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Tue, 1 Dec 2026 21:43:48 +0800
X-Gm-Features: Aa3M54pLY3YHeaB-Fy831fC2b_BeRlMXpZDLrg4RASiYVWotydjj9q2SWz2PgIM
Message-ID: <CALjSBEvjx1AJCiEp2pvY_9uU0HNsCd1SoRwMUfGwmVpCCq84jg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] dm era: refuse metadata rpcs once the target is suspended
To: "Denis V. Lunev" <den@openvz.org>
Cc: agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, 
	dm-devel@lists.linux.dev, bmarzins@redhat.com, thornber@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3z1XT8VFPWK866uHGVZnMs_V2siUvktBXTngvyKg1i4_1796132641
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:33=E2=80=AFAM Denis V. Lunev <den@openvz.org> wrot=
e:
>
> From: Denis V. Lunev <den@openvz.org>
>
> An rpc reaches the worker in two steps: the caller puts it on the rpc
> list, then wake_worker() queues the work unless the target is
> suspended. stop_worker() raises that flag and drains the workqueue with
> no ordering against either step, so an rpc can land on both sides of
> the drain.
>
> An rpc queued before the flag is raised, whose wake_worker() runs after
> it, is never served. The caller waits for a completion that only the
> next resume can deliver, and it waits holding the table srcu, so a
> reload blocks in dm_swap_table() and the device can no longer be
> reloaded or removed.
>
> An rpc whose wake_worker() read the flag as clear can instead queue the
> work after drain_workqueue() has returned. The worker then commits the
> metadata beside the commit era_postsuspend() runs in its own thread.
> Both commits allocate from the same space map and take the same block,
> which corrupts it, and every commit after that fails:
>
>   device-mapper: space map common: unable to decrement block
>   device-mapper: era: metadata_commit: pre commit failed
>
> Add the rpc and queue the work under the rpc lock, take that lock to
> raise the flag, and refuse an rpc that arrives once it is raised. An
> rpc that made it onto the list is then queued before the drain waits
> for it.
>
> Userspace sees one change. A status query on a suspended era device
> used to block until the device was resumed, and now reports the target
> in error.
>
> Fixes: eec40579d848 ("dm: add era target")
> Cc: stable@vger.kernel.org
> Signed-off-by: Denis V. Lunev <den@openvz.org>

Reviewed-by: Ming-Hung Tsai <mtsai@redhat.com>
