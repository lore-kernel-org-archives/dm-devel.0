Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678049;
	b=f/RpTKjP1BPpb+9yAUfYFjSSTLUQOP3k9sEEM8SCwJjtE7uSOMjMkHgjK+WbufbNcQbR
	 7eo4WMo0HFSxJKt4koe/ZsBmE50pzoGMoDJT/GRyFMnr9hVh1tWy8nh4LVktaAgAtWPWN
	 K5M6UAr5TyIZuyqPBeIqaLfUCMgofNQNw/2d9c58m1ka/KoVR1608WlTxzHWOwwqLXSEX
	 5Kb1fQ+Yu6Vyuc8AgMHt5GyNkT/uB6hEzKDRrKMp82aLnZWcpdAFyAytOTk6tNpHQxCiy
	 WdQgYLZI060ix+3kPuQ25Dchn2Q2gL+3mL7mqvtj8L85MXB62cjG9i+mlu40kPPvGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=OYlnBx3qZOHyOGoaI1IGUSVt+SntYxKs+uFi60h4thc=;
	b=mDix6t5Oy6uC3CrUh7yEY2Afrv0eVHEMaWy/37p24IVAndAoPoeTYOwd1S8wcY7KGtmm
	 JnWIXWNToUfCAzM9mzmaS2S6+U3kMY7AqmFZVs554cFzhb6dXFUGYksNfyNsxB86I5R+d
	 gM59LkO/f8oCxSSuQNZj68erSyv2fG6FLrl/biBV6Vhx3g44y7nKnWGvAnt804WUZcAfJ
	 UXkzJCmGm2aAs422br8NIQlkWYyjDcl7l5vuRjV3ZMFLMcTfW8IKNmAJ0aV6a6NgBVMcH
	 nDUCHLP2y9RwaFVctYHnEEoh+5OcCJ6ItxnCv1tG6ygcNmiPo+GMyjHrXfrrV4T8IGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NO3TNf+O;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08C5606A682
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 21:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A08C5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NO3TNf+O
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so1488635e9.1
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 13:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796678047; x=1797282847; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYlnBx3qZOHyOGoaI1IGUSVt+SntYxKs+uFi60h4thc=;
        b=NO3TNf+OTNTw8Ma8JbVwCJxW5Y4WBRaetFtQ12Gtzl7HOpggw6KpacJ9rUte8qMA8P
         oX0dUuAgXG1Ci81jK/5l5qdAm7iB/9Rej9AFv2dDyB1YpA0JI/xZks5wKL0uCg2RsX9h
         fBXnNQ22sO5nuHCg/6gO+GA524JcM2u9YCzkyjn/l20XFeRPZef7a65Bai+JiO/HV/tp
         MUcmf9dqv4IvCnpchiOj+PYxAX7SzCvgdAjP4L5hwQQQYAsnFPaeRgu+kwTkBBUdk7aW
         Y9UczRPVRILzt69NGqs5fepJEDWPCF9FjmM2ooSFSo8NmYO9j9wL5I6PxY+JOlIjcdUM
         xWHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678047; x=1797282847;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OYlnBx3qZOHyOGoaI1IGUSVt+SntYxKs+uFi60h4thc=;
        b=NhDCg0DdyOGqCUd/fuejBaYFaIhG3tfuGJw1BACZ0FYMSGbrZeWPlQnch2CersLtmN
         y3+Nrmh18MPBTyyesZ3/Eb/Qdul7PDxA/JqI/Y2VuwsXpsIyNw1LDDkYGnadZB2AHvR7
         SGeXJSqQOyFplr1/Fx9mo1OnVITvzIt8lz+1z2mQdnzJVXQ7w6W6+X6DO9nKGdzFKTFL
         HMyYOLVuhlyShNxkx7FFDS1U75mkNrDX1LoPaQ+8zdbXmTOnwATobwgv79IvV9OlQwhc
         R0EaKOuD5S/XT0JwU2lz0u7ZDDmWO96pXp4WD1ShopCNxSB8SxXB1zHps2/bfXfYpxt3
         fp+w==
X-Forwarded-Encrypted: i=1; AL+hErHkFXt1v96LBEiUXycFcte1UHegP/fYtWA3djaCAu6Puef/qe7WJeBDlMhBnvYRQ0cdMP3Nrp9FbQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+o3Ns6Jn5GZ0gySmfDA5SAEQuswO+Vr5HVd2XcKBC5RW/2EybR
	hYy0pGzobKGKz1LhvH+CTIQOL5L5pgDzKb49B9/+0+a+T8zRQNLz4oTs+SEuungFKN3KN9SgFr1
	w/iOavHc=
X-Gm-Gg: AZFdTZebm+ixgt/QsrkN/N01j9phdemCqmEvcxDhjN0d75ge9g92MFCbxV3EMJm6wEo
	DRq3C1jzjDMsQtAMh2btBZGUL+xIaizG6c+n9SmtjgiVrhrMUpPhDoIkb8OJMeGYxSsSvrTeHsU
	p/9sWqzY6FWYULYc+iPjbPONlGKHrAYNWJKrNHdF18zG22iJwFV94de3TYJRGXDrwdIsnhPmhes
	Pl1ZZo0dwleGrjYKg8i89oh/2ShG18SRsjuoNwAE+vEJXVClXiV+U9eaueJcEs8It4NlSqQbP2f
	gNFpNQoR0WhyuDCB3a5pFfdz10on+KsxfpEaOEeUbKqevLvpGWpM1Djfu2wI5kfwh2Bo+RQLOBr
	fIx82Opk83DMAVAmowewQCvadKjA5Nvg7ac0vKxcC3n9Fe39maEVVJ3clMoW8AOuVrS0NniokB8
	p8geXpbCQpqhX9NNk2lDdxVFYQD/5NnBB439j+Qjs+Ba/5xaMRcGy2toxvMWgud1oYJcMW0Qt0y
	P+Kliex4Z0Kfue//39kBTWvUFvlYRrCi04zSmHDJ16Q3ZTt+StOV29/5m6awaygga7SeaGwLIik
	527zHahWkRKteZPmc8l4HhJnYHSImp4jcsDT5HOyRNQ1AUMQ9BDdkgpRwhdsUvQN3UoV0W/Qu4w
	NAErknxQ/5R0VyDuzCg==
X-Received: by 2002:a05:600c:3b07:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc06bae0b7mr15831845e9.6.1796678046993;
        Mon, 07 Dec 2026 13:14:06 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06be8ae7sm14786095e9.9.2026.12.07.13.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:14:06 -0800 (PST)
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
Subject: Re: [PATCH] multipathd: Don't look at pointer to removed path
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 device-mapper development <dm-devel@lists.linux.dev>, 
 Martin Wilck <Martin.Wilck@suse.com>
In-Reply-To: <20261029235014.818202-1-bmarzins@redhat.com>
References: <20261029235014.818202-1-bmarzins@redhat.com>
Date: Mon, 07 Dec 2026 22:14:01 +0100
Message-Id: <179667804163.289880.9735975941202683430.b4-review@b4>
X-Mailer: b4 0.16.0

On Thu, 29 Oct 2026 19:50:14 -0400, Benjamin Marzinski <bmarzins@redhat.com> wrote:
> In uev_update_path(), if the path wwid changes, we remove it and use
> needs_reinit to re-add the path. Once we remove the path, pp is pointing to
> freed memory, but we still read the value it pp to see if it's NULL before we
> check needs_reinit. This doesn't cause any bugs, since we don't dereference it,
> but it would still be cleaner if we stopped accessing it completely after we
> freed it. This is easy to do, since we only ever set needs_reinit if pp is
> non-NULL. So just check needs_reinit before we check if pp is NULL.
> 
> [...]

Reviewed-by: Martin Wilck <mwilck@suse.com>

-- 
Martin Wilck <mwilck@suse.com>
