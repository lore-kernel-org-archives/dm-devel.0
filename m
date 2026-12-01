Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132761;
	b=Rcx72Ph+HNwtuG5CVuR0lKIZnZc/8m7ZrYpU7IxSVZKj/KD+NJJfBDSr7KDSjlwkyiMn
	 SqyNxNKkls0onjHPwJhJaDi+QiW33MBThD9V9sf3Ha+iUlcYesp7OdHSD9bnvLy8PbMzN
	 6cHp3/Qn2d089gXKYpGnDhfOojIskjRVLouUWQj0wFGmV6OrTiyHxnwyV5EUi5EJjuciE
	 4NU7J3u618k6V2j9TPlHP2c0tn1FbYfVSxqrmJlbdgIpT03kTtKdR1Q6pux/DwiOm9v0C
	 l7z+zcWqjsCDLD382EUUk3jLSQACiIacsy3PPYe623Ho5qj1pcEpIMfTgIMxcX3ntjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132761;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
	b=Fqo7rvY/bRPj96X3GP6afOesZ02S3W1EKidH/pzhjLtNzErMDJ+pigC+cY016szF7ZLV
	 zobvRLnIBzL5JKIdfShkqfFmGrL7qwcdZ8Jy9MPRk4lqFZQnzXgNhWrokkO4XSXKmrk46
	 c3MNebKM5raBU2ibzqctRxraRi3OPiCuonIcNHt1iOo7wlY9vT2an/wpTn7F6MDQXLUpy
	 r3JjnNehoUZiK6hRWzTM346JpMibA19pkuK6g6J0DnhygY+rg5F4j9tsnjWq95VZTsx84
	 Tt2uEWjH1qNq0xqgZ6MrPOcIL00Jmezq3+TZ//09glWlkLBMK2dGuAMzcGPVGODZjhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DwlxXVa+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0402A606A327
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0402A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DwlxXVa+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
	b=DwlxXVa+Dt+pDOHm3nJKlowcaLqp3tnZmle/HFH2npAQ1k9fg8S52k5aUg0E13lgNCwzWv
	HUbIgdEaBR+6LDhRFcxW0EdqmGS5JsRH43ZlUYJ3tFw6Nxi0bzoraqZjoQ1B+Q0vPD3Y18
	dmmXP47GQaXj6PREufxBJfMzykLmJ0M=
X-MC-Rep: binary re single
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-306-DcnRyfBVOwGbkmn7wxnxaw-1; Tue, 1 Dec 2026 13:45:58 +0000
X-MC-Unique: DcnRyfBVOwGbkmn7wxnxaw-1
X-Mimecast-MFC-AGG-ID: DcnRyfBVOwGbkmn7wxnxaw_1796132757
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3afb7371f79so17851061fa.1
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:45:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132757; x=1796737557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        b=AAWGitS3mvg1WIjYmKoIXO0h7gGH/5YA37wv4GF1Py1ncX4Heyn8oVaREdyp+N+6YX
         LsKcjHXIviu1eXpFP6mG/QSjNir0dhh9n0aCBDteuEwE4ZtcdeXZP3ineGLhBSck/Lsd
         ElpT86Zgv393kVS9Fnh/lOKWrA1SnwbsYKsH0G31yOm7/Fm06nQzUubBFs/sBHxrnIyB
         /FXIyh/XsOcbYGb9QZwN4BHIFlt+U+mXMT3aOnL95pUO41VoNApl+zchQ6VOg6Q+C2Zf
         BB5yOwjXJqNrddKShibDIt06Dh0H1dOPkWS+Vx7e4y6jvg2bEvDFf7ZWnXWeiQKMXc/I
         ZHEg==
X-Forwarded-Encrypted: i=1; AL+hErG6SrEqzoqaVmX3CtGSphz5hRk54TwatHCkvNfP2dAQKmAZbM9qrB9wT0s+kPBxk09/JlHMb3CjNA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/10TH72OU8MdCYpqAnmP1yjeHYUUHUkh6TTKDdVURv0lvZa/NA
	KnKao1LzuOp9g+c/WMVHQ2gMgIjLyKR7h16D7pVRCQM6nAMlgHn4kHGdJIf3xwmMOVaFZasv1gU
	9IaoAQhKchM1yvKYXcXE3vv6IK5tcyp393/2XkZERl0yAtHC1SDQAX7JFPqOcQfAJY1g+erFEhz
	2IxZ9CUDPEAoJLHyyPWl1eF0IMSCh5DG6pDg==
X-Gm-Gg: AZFdTZfscRyDoED3qRT2BJZ07oCem0hPBKdSS+uCW46GPiAB6CZdyX+8Yi8bvuOY00S
	VzGgzJvSiiWCBkClAEWQ3T6T4rC1BLdvfbRlknpyLW1V+A4ym88tAIpY4PD0hfrxbxGOh5qbT/S
	rRPXMzDTtLm1aIDLf7477paB1nS5D+Gka/G7wA4uyP5JI4zRF6f/tAeZHelDU9x79zXJg5xjGYk
	+TGNLnc7tWTGjjx0gawkrWSeXFnbrDvOc8+orKMOI0YTc69sOc=
X-Received: by 2002:a05:651c:3617:b0:3a9:9eb0:de86 with SMTP id 38308e7fff4ca-3ae7b7e86c3mr85227821fa.16.1796132756993;
        Tue, 01 Dec 2026 05:45:56 -0800 (PST)
X-Received: by 2002:a05:651c:3617:b0:3a9:9eb0:de86 with SMTP id
 38308e7fff4ca-3ae7b7e86c3mr85227711fa.16.1796132756619; Tue, 01 Dec 2026
 05:45:56 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130182704.2728591-1-den@openvz.org> <20261130182704.2728591-4-den@openvz.org>
In-Reply-To: <20261130182704.2728591-4-den@openvz.org>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Tue, 1 Dec 2026 21:45:45 +0800
X-Gm-Features: Aa3M54rAyQMufVPwHoLMo4YHlTieaBclwdehb2W5wsym2CfrGVwU9j31FufgYiI
Message-ID: <CALjSBEu2d-YEMq3v1NU7Sk=AsPgbZJkisuWOYVRD97_cjDwD4Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] dm era: construct the target suspended
To: "Denis V. Lunev" <den@openvz.org>
Cc: agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, 
	dm-devel@lists.linux.dev, bmarzins@redhat.com, thornber@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: O1b6QfXtg96ptLL0LQ9PDkg4aGBIfdhFD-p6ez5G5wE_1796132757
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:35=E2=80=AFAM Denis V. Lunev <den@openvz.org> wrot=
e:
>
> From: Denis V. Lunev <den@openvz.org>
>
> era_preresume() resizes the era array and commits the metadata in the
> thread that resumes the device, and starts the worker only once that is
> done. That is safe only while the worker cannot run, and nothing makes
> it so: struct era is zeroed, so era->suspended reads as running from
> the moment the target is constructed, and an rpc arriving before the
> resume wakes the worker alongside the resize. Both allocate from the
> same space map and take the same metadata block, which corrupts it:
>
>  device-mapper: block manager: validator mismatch (old=3Darray vs new=3Di=
ndex)
>  device-mapper: space map common: unable to decrement block
>  device-mapper: era: metadata_commit: pre commit failed
>
> Every commit after that fails the same way, the target reports "era
> Error", and the writes it tracks fail, which takes the workload's
> filesystem read-only.
>
> Userspace gets there without trying. multipathd asks every
> device-mapper target appearing on the node for its status, over its own
> uevent socket, to learn whether the target is a multipath map, so a
> target is asked exactly while it resumes.
>
> Mark the target suspended when it is constructed, which is the state
> start_worker() already assumes it is leaving. The resize and the commit
> then run with the worker held back, as they must, and a status query in
> that window is reported busy rather than served beside them.
>
> Fixes: cca2c6aebe86 ("dm era: only resize metadata in preresume")
> Cc: stable@vger.kernel.org # v5.12+
> Signed-off-by: Denis V. Lunev <den@openvz.org>

Reviewed-by: Ming-Hung Tsai <mtsai@redhat.com>
