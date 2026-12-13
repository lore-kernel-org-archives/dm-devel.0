Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192608;
	b=T9BN0jk+nyoPCO9tL/+WsmZZ7KaJHYOYBfX5906T1HbTM+03ripC73WV5DbArcxKaMU8
	 OJ1OwqBWYkVkGtqEi0lXg5kw1Y1ASEGeeW3/Nz+MmeD1njL49qHLCokt2vf/tMBqqW4DG
	 QDrbUkN64HQG12kN2TsXknDq+2KuWn5u69fMq9xH7/N9lhaw4NsihnFQQheRdC1HnnqlH
	 9x/zwpyUKi8l1xD6X3EVipu0LW4LKkPl4lkJLjyGl7q0c1aiDqMY9axVZN57JE081BSRX
	 4G3/KiR4O5XVwe6MC7/nnYjhdUOqslhSMZAjDDZa8MHvKhD0zNpfGyvpc8tI8bnPICw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192608;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4jaA2BB2Lz9j+m+MACacHVq8UwChelqX3cWQX4b1W0c=;
	b=VI0iuJnvGdd5eC2AEIOTl61tba6KuV+XIEoCZKd/2yvhYtavPl80lD85rc/ZtK6pupiD
	 kaIwJ7Kk6U+qvwGR5X/P5UWDA2I1wBVb1SPOLRgqbRnsWtE8z/gsH4Cd30aV0lTHFkDYY
	 GL6u30IGQGXyobpLJUiNAzfC9AceJCYC1W2qkzf+Cnb5lALDqem5df0Eg21IqQmjLlWao
	 szOiB538amCsiH3KbxkuaApaRsGgXH5hT5ytFq5bZIp7VPfyfEphoNtLsi3F/Z7tRwK/c
	 PLPudXH5bDaw005pxDRrIm0mbQWiokJfMP9Op1hHWy9BRSj6lW38oHYu9kf7Nc3i1Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iu2NZRyc;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D5C606A31D;
	Sun, 13 Dec 2026 20:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iu2NZRyc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797192603; x=1797451803;
	bh=4jaA2BB2Lz9j+m+MACacHVq8UwChelqX3cWQX4b1W0c=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iu2NZRycC+kx6G1SWsESc39yECFgLG89p14u64xcZQrIswVopFOrlyZ1MxscCDj9A
	 GFgSvQTVAetBJn25IsgC172tWlnhFV5RPQcNkOUiG1IttW5a1zuTTN5vx86ei9C5ZT
	 whR376OWiCqS4tHfbyyQ/ji5ve1ZgAQ78QuPHtWbtMun30oDbw1ZK4iThkZIl4M5go
	 i0LJFjOevX9isfuzT8HyY7gVFxzdHJvEGD67YJxsRbAq9NuRkHtOQLnqnIEsasydOl
	 4ZW/HzRxwAi/pcq+2TqsbsBQScjymr8y2iOlar/baZv9dro+qc/iCncaUfsw0Af9ut
	 Q+LqXoxdxELfQ==
Date: Sun, 13 Dec 2026 20:10:01 +0000
To: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
From: CLS Labs <cls-labs@protonmail.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>, "cryptsetup@lists.linux.dev" <cryptsetup@lists.linux.dev>
Subject: [RFC] crypto: Reintroducing Threefish for storage encryption
Message-ID: <4l2rO7Bg9XjRgiCma-OgfcDB0itYkJF1TW_sr2ccypds-HydcmHnLQU7ys-EhDRGlcV70gtCVRQQosOgDX4xiwil76h1OnonKMYwP4b_-uQ=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: e59a50ae7c3908595a3d0233c4767906b9111b13
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello everyone,

I would like to propose reconsidering the inclusion of Threefish in the Lin=
ux kernel Crypto API, with dm-crypt and LUKS2 storage encryption as potenti=
al use cases.

My understanding is that Threefish was removed from the staging tree in 201=
8 due to a lack of adoption.

Considering ongoing advances in quantum computing and the potential future =
applications of AI to cryptanalysis, I believe it may be worth revisiting T=
hreefish as an additional option for cryptographic diversity and long-term =
data protection.

In particular, Threefish-1024 offers a 1024-bit key, a 1024-bit block size,=
 80 rounds, and a native 128-bit tweak. While these parameters alone do not=
 guarantee superior security, they make it an interesting candidate for fur=
ther evaluation.

The intention is not to replace existing algorithms or change encryption de=
faults, but to explore an optional alternative using an appropriately revie=
wed storage encryption construction.

I would greatly appreciate your thoughts on the feasibility of this proposa=
l.

References:
https://www.schneier.com/academic/skein/threefish/
https://lkml.indiana.edu/hypermail/linux/kernel/1807.0/00809.html

Thank you very much for your time and contributions.

Kind regards,
CLS Labs
