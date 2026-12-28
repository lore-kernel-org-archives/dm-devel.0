Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476662;
	b=kz41hHLDOgrB4cA1yapPOGSPUFtNp0TKIzN7xEJkreEExqIHFQ8Pt8wNY+labzUvzDXJ
	 fnOi38sbF5IZ5SmrkJO+2mmqZIqxFwamJNHQ0iHadgfiOd9unnrLblYceR+Wo5yCZHbh2
	 exQn9qIKmdp9ZLg0PF7OxaVe+mXQ29umoHsy1+jBXSAKx9Q8iOUvihHidYvizta8Tqo7i
	 4BtM5wktr8/uDogY213j/Mv8wsgZmF5/74JgfaMbudUT8vY5JUEAKXD6UZHMPzmNT+nhA
	 ZBDozeV/0TxQSDfuBl53yWiBoxEb662PSPxUz44SuTqrYfaCkRHn2UBEBYPmkrWVDQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476662;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=EMUY39fQKOM5ksqPG5XF/ww7NWsolAQGgojzigx+9MM=;
	b=gIlB9wJqzfFMHIfde8StHAyAbwsE+v7sjDTOxhC9wVh6JIXiz7NwTVcvxd9iBUzK7grt
	 NMd/wmCDVpD+q7dfRebZERwtdJQBk0wi0VjNLczRLxWranYML1mUmVWvRdTp1msKwQFrR
	 F+bpf4wn75ryE4V7+gjSRCtgPOhVHk/lHl0Ffpr15tW6rgAyqqViLtC7kBbScHSQMS31g
	 qI7Wz7f+yNrKfbk5m1EYEaM2ZDaM1XRd3oS23lytvwftuGXq0fslmvRyUbiPmlQpO3aU/
	 kfxvaf3bPfdnkzpeflywpoj16UIVWBNXMhbRq5beujnI/jdKJPy7Tck87b1r6IXb2IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=U9Bxjy7d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C29606A31F
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 16:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=U9Bxjy7d
ARC-Seal: i=1; a=rsa-sha256; t=1798476657; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=E2dX1g8MdG4cYS7VpMRuW8DtHHIgoRsGyb+VQTd1ZGyVXxrvEhNdiZRZYiUJ4Z4EUTWLKhljXxAD/NrAhy3RRuolWXZE9a4od2D8S2GoNf6uvV1AsvS2KTOuucHuAjDsXEKT5Tlct7iVGWKUGj1CWf5lZgSMIO5xbLrEIWIHHY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798476657; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=EMUY39fQKOM5ksqPG5XF/ww7NWsolAQGgojzigx+9MM=; 
	b=j8fcmGkyvmhfZlRcAOekeXcMQYYdmcI8FRtSQwbnfXy4BggORQpNjvl5IcekDUQXvRV/FGvWxLQgjcTWqVltjRUVNfEMmhIOpvXs4KrHgD9uaFYjtDTnilW7QuX3W6qGbRlPGXJnxGqgb+WB6vNWRw3qttenBmvshsXnMeFxazw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=U9Bxjy7dWPgDn50mkrzgEtxApI5ydgCOkIwZ4qNsNWxjyWXlLl5UZevFXTrD0qf9Yp32OD+p3Z0ArZ6om5jcYzLbhunxhYh9465t5K3Zvuq4G2/fkC3C7K5cMXgR6O2KGKGPy4pVlGiujePoaqyszdcICcqN2ggAJXNFv9OU4XQ=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=EMUY39fQKOM5ksqPG5XF/ww7NWsolAQGgojzigx+9MM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798476656019714.9406965783738;
	Mon, 28 Dec 2026 08:50:56 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Ignat Korchagin <ignat@linux.win>
Cc: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Milan Broz <gmazyland@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Yu Junzhe <junzheyu1@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
Date: Mon, 28 Dec 2026 08:50:53 -0800
Message-ID: <20261228165053.61374-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com>
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com> <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com>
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
X-ZohoMailClient: External

Hi Ignat

Thanks for the review.

On Mon, 28 Dec 2026 12:42:08 +0000, Ignat Korchagin wrote:
> So maybe the optimisation for cbc(aes) belongs in the eboiv generator
> code instead and the patch here just disables it for other ciphers?

Do you mean splitting this into two patches? One would use the AES
library for cbc(aes) and the next would clear the flag for other
ciphers.

> > +		clear_bit(DM_CRYPT_NO_READ_WORKQUEUE, &cc->flags);
>
> Maybe use pr_xxx() here to notify the system admin that the flag they
> configured is being disabled, because of incompatible crypto

Ack, will do in v2.

Thanks
Laveesh
