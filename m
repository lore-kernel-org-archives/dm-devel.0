Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850352;
	b=pdlcJ4BCSvGOy+29sSslUeRdNsEGTIbSisXErjLZREtOgjpPEKH7JkebP08xw4PiBDHw
	 GakzxGtBb5WbdsMcQdUpKaXufxDJ06Rnh9ktd5yscmG64FaqzZEYfvYgTXk19z+5il8fa
	 sVZuIGMF2knZCJJSs8PmH79XJN8aCbzM72NxrDEovU0OvGfPx9ZNXLNBsYo3H+71FlaeV
	 LISFi1KnrZPfJneDdc5YiESAqbZIdfVTOpuWV55k923hMBMzJmrUV5NLBiZ/AeuGWgkRi
	 0AsPBBro48Zo0ATSebiIrOZ6ETXVOEIR19mNWRzNmewSeurKdVVbKJnGw4U30aEqI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=GaisD7mRIo+W620dI7pFSoDNHnh/64l0y6iVt95ivGo=;
	b=B7M+K5mfogfOB+CYXNZBF2LlkU74p2OCvOoCWbAxFi+TMSMyBSAALeqlVNj8K2gIIC8u
	 WQEHPuEquyEeRfALkssnPcQclZXyQExwSsOareUcL+RW0m3BIh3LBWFhwrxphRc3yFhq/
	 xjZNVQpPJIVFqK2n72ZDmdC1lU1i/dXQ/gnaV5eq0ZjqNfoQIwelbqTgm1Vub3s+GK76O
	 MvqGzoA9uc7X+EotY6v9FrFRG+FLgcjBOyekA74NCqFWs0gy2bNk87m+NjPaOTH5iQT91
	 J2lgLqpOol1s9blW8wmv9uELcB0SsK2FX40hZRjz8FbmvyhKIC5Uhkayx9a4boYuOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DtjvJO9a;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6341606A336
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 21:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6341606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DtjvJO9a
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb61185057so9389195e9.1
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 13:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796850350; x=1797455150; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GaisD7mRIo+W620dI7pFSoDNHnh/64l0y6iVt95ivGo=;
        b=DtjvJO9a8WT2HDw2MpSVclLcQZO4s0FK6IgfNLD49SnsjjZPIlsL5w5Z9+KP2IO68Q
         EM1Qoov1/3O7t8pJJINsDr++n+J64DX5mmUAYvvYB6DRaxetpd2LaH76Ky8+S6iJPg8b
         5I4n6GKWoVfzeVfvDWPGoxIkEHcWmKNDrXt2J+bFbswZNbTlWrdlODuysCBw2DjBNraA
         jinocelZl2aYa7i+EKRpKPOl5f3mYoEbMNIAuXB15KA947yVKmz8eOCsgcAVxQNqkep5
         kGO50igo9xhhigmf+klhddfcdy2fm3HjaLpkIQdW1wVlwycaUqQv5yJ3OZOzRA/qYcX4
         /s3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850350; x=1797455150;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaisD7mRIo+W620dI7pFSoDNHnh/64l0y6iVt95ivGo=;
        b=uT9E6MW/HDUjFz0EqOtNb49niG1HRncH2mIyfWITCEYcYa2Y+W6UfoH33dFSq92Mtq
         K/NGa4+h4TTjYadwD4WsiUMYq1jk7Xj+iWhPKRv7uvCN61ZfCTu1/DDHKvrGdF7cS/j7
         ZGRQlKWLe+llLUSZQ55CaolAa/B8dsyYaEVAYVPDIfzzErRMdZr5FanL2G1ExOlbBTNq
         q0nd8V+ckgOlFyIcfy1I82WkvsfhCOlh3rXXVO/lqORPQTyQ1CX8vIbRjx9gHTKJ5L5Y
         7hfwP3hKyC2luLFg6rPWR3fKZ8JvMCOvvkzOo35bFIS/6TrxkF7X0ofZ3OsKJcYQj7Th
         4Fwg==
X-Forwarded-Encrypted: i=1; AL+hErG57Xm/FUMy9gNk7R8Oj1CrLWEq0NCLMAf5CX7FKIHKrDn4YOCvT/+fkgpH6gLQaQeiZi7x6iECig==@lists.linux.dev
X-Gm-Message-State: APuU4Z+tSU1Mm6wk9OynnmpGFv/+VD+24rpCZhwgKnxLUelBJaBU1QAU
	VBviQke/WY9Zh1QSusMnAnz8qfnQpS02eQi0Id7uiLn6NkDB2VgRk4DqRfmnFH4rC2s=
X-Gm-Gg: AZFdTZeL8xncZk3we+eGtGunnCXLbejRsg6JF5t/Vk3Z6iRqssukKARwo8vVkngLOeA
	3s6nZtIkW9XVAzKwEh0RPziA9EtBkdq+D4epP1o3jb6DGO4mMD8dxlHfXjvEcfNJ2Xvin7GurAL
	+sVCMHN8vV4Un/IDGzdkEhEB4xZALt7gM9glOt/f3cCSPBpM+4e2p1wvXKhpPM0E6mFhl1medpc
	JYsEfKU78+1MBsVejsaV8HY6jQdJsNX8QfobUqifAD2dCzOWX8yr/qkJDq9UPkmhiR6OPYqVQUF
	drFQ+37wdhNWKwJpuzK3nca0dSm/ZYjY1isM3SpIl0y+w4dZ8pQufdxsPzCe8vxKrdPCVOigIaZ
	51SVpmN2ivV48aitkASKDXLnev9ajeSpazEM4UmsajeX1DDreTKnfreFOzYTcBzx3W9oMOVZ1vH
	bJu62qYtewTf+O97hXkj6knkC0D4K5+dddbXGvqkPuJIkz6LniYN4Lb1x6584Nln5xf7zryem6H
	qHHdgEeGzaRtsglv3YLyBLbIeJaJ1N0KGLuv8EEwJOlNu5VOFnwcVxS0ykHUJu65g0POdEo/P93
	TTRqSpPkhZtrKg3ZX8rRpqYn1D+MQn1hMtccgaemfHwKDLHJlUi0oZz74tlonYYyymImVv5ul4h
	WqGtaizkssXmuVyG0
X-Received: by 2002:a05:600c:c093:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bc0ed27e28mr60483285e9.6.1796850349658;
        Wed, 09 Dec 2026 13:05:49 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc1a989850sm6198535e9.2.2026.12.09.13.05.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:49 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] multipathd: make cli_handlers take a wait_node
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 device-mapper development <dm-devel@lists.linux.dev>, 
 Martin Wilck <Martin.Wilck@suse.com>
In-Reply-To: <20261202045918.224384-4-bmarzins@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-4-bmarzins@redhat.com>
Date: Wed, 09 Dec 2026 22:05:39 +0100
Message-Id: <179685033925.875024.1764676444962134599.b4-review@b4>
X-Mailer: b4 0.16.0

> To enable client handler functions to add clients to wait lists, add
> c->wait_node as a cli_handler argument.

wait_for_event() strictly needs to receive a &(struct client->wait_node) as
first argument. Is there a reason why we don't use struct client as an
opaque type in cli_handlers.c, and pass a (struct client *) to wait_for_event()?
It would be somewhat more type-safe. What you did is also ok and follows
a common kernel coding idiom, so just an idea.

Regards
Martin

-- 
Martin Wilck <mwilck@suse.com>
