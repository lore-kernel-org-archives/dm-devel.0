Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612221;
	b=wpjKW7+8iNgr/jZdIDwWLm4d1vIBHlndYQRFK0wjtkCj3tLbbe5EgysxRkQhT8SpbGKr
	 WBVXEJQbggb3Yl3esUGJyBTXMhKn127PwJ8SuwHiaW4ix9PjzSdltgYBI92kYVB0VHfa5
	 yT8XgL8wKJ7pqTdDzcGth5QZz7jelX/bDan4RrZYTgQ4OYTGbLtNwPNz0z/3hcdPvCLtV
	 jzBe1ixoyavz8KWWOQ63f8oDJux3IrVD3x7PRWy2qotYrC5nUKm2RH3tOplU4AMJcFh/+
	 xh/+kou84AcfH/6xBZ91jyD7bMeMrMC/2ISBOpptJgn7OOg33421tlGyu/K+qe9m74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612221;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y6xcHP42M/bMgNMNbFCyElYe2vdTTvQOrMK4AFbTc0k=;
	b=5W+0hETa/uPTYLMx7Z/iG5eJ7xZx9Ajw8MmHZOf8KvOyCEWM17VPbBADRSLoshlHBO7/
	 d+Qdu6X/0QQp9k9AVlNKZOZDwo4chKPmM88W8mZLPM36FLiOUXPcLc8yc6UR+RXHoPSTA
	 lya/j0G2QZTFTLJHxY2h5wAPv2qwHG6NYoX5psprsnsjwkzjmwr3sMYdwX4CSBnN3vYuu
	 rOAePMtLV6U0S4t9doa161C/AQJKWrBpgpVVIC113B7Ddw1nywk8MBTt+GnUEDSbtH9Qa
	 ClUs2R9U/pz0ymMVK9gnf1DSigKNJ4kRdJQCL9JodlkEiM21skL3hGMR+/499MVBing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jakejoyner.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3C3606A324
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 02:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3C3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jakejoyner.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3875618ad88so311550eec.3
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 18:57:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612220; x=1797217020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6xcHP42M/bMgNMNbFCyElYe2vdTTvQOrMK4AFbTc0k=;
        b=Vtj6cYwjuYAMLR98YzGhsdu/7roHlUZsz4dNf1Jh9UPIHadUtx//I/j8We4yfo3dIM
         HjhTwn8NUcKoxFjF160FDkDLR7CJd0vwpF8DVPpZNayRtznxJnIBH0qmBeH9fOxwV/xV
         MOnAa9+L0CeXpC6cXU5lw95pd+XowHh0D+weYjU+TxiOPmj8x4nusnPRuIfXu8gQywWl
         FdiXGO4HFkM/TNFG99Hyg9ISs9rbVQDQFErG1uJz61gHAlORsoR4Rtxx5gUsInnPFIln
         peRD+WM3t8/CXGNVsTvVgN9RNJFduhTBpTn7vos7BCsyUIzGBih5k7++U+1nIkJGBOcg
         iTbQ==
X-Forwarded-Encrypted: i=1; AL+hErHbKUnAeAUeV8VWrOpdFLElTN2Xx7EQqsPfzbDwKDWqAGZiMVPhq0UGcfM6pgWg0xPHM4igvisxMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeM02EOac6LQT2PW36Yd7dXw3X3axQy4AAawhrAB8XWD12/Ech
	qfDYyTmbMgdnCEVsrOG5eBuTbuJGFkXygaA9pyIDu/xS+/BJiLREgEqQ
X-Gm-Gg: AZFdTZdnLBef22IjZr+9BMEHDNxeFGp4VaYCiJB/6OvgnAEfJApX8oqa8HJr1Iahx9m
	BCP0swQcDTSkZuQePfScfLaYA+E9aJKuW0EngCygW+6+EbApcAwHaO+PSLOGVOQQIBSc3/2dR8N
	UcXku7ZPVqb+D1o7+Y61kN4Zpw8hDUDv1lv7i80KL6e6KoRjIqvYBaRGW3iMuGrqo4Nd3IIwaQk
	KYEYHvm76qX1NDwaxz0QRMymyUmDJLjdlK2KE0jixJ2t8wy7OoLCYewKY44x85ZVGUaeTvENsC5
	I3UA5/Ns7+GxhDpKI5Vo0lmxK+Ft5BAQ9f2vGYi8ZQN2MTHZDKNKvitGB1qdRF6s7mnI3O+Oxid
	C9WLAybDr+Zg5pvHgUJsZYD25cuMRUDTTzUckittpPsiSh+AZTNaNsRrEaJkckVns1ilaYRJioL
	FkxIBsOgj8zTv8VJrbHSCBpuGNIsKST8FHRMwr6qWBUVOXkwSepc0gDgIEmu74Pb88nA2dMvHpq
	7Y8T7N/MJYYXO6qtoarOGXtlWAjkNgBSOpOCf/DiHgCxSQuNH/3gxipoZnv39aENuzCrjJQ8m/v
	K1V9vBC7MhWG3r0bOkiwjmt+jmzjCAf1Y3gjXUBAYB/HyPqubyKa7wIW7A==
X-Received: by 2002:a05:693c:41c2:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-387606e248bmr10897988eec.1.1796612220467;
        Sun, 06 Dec 2026 18:57:00 -0800 (PST)
Received: from localhost ([47.156.153.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm40544464eec.19.2026.12.06.18.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:56:59 -0800 (PST)
From: Jake Joyner <jake@jakejoyner.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 syzbot+3f8f5b65af8de862dcec@syzkaller.appspotmail.com,
 stable@vger.kernel.org, Jake Joyner <jake@jakejoyner.com>
Subject: Re: [PATCH v2] dm-verity: fix shift-out-of-bounds and overflow in
 hash level sizes
Date: Sun, 06 Dec 2026 18:56:58 -0800
Message-ID: <20261206185658.83253.reply-1-jake@jakejoyner.com>
In-Reply-To: <20261129233042.GD2118@sol>
References: <20261123210544.196717-1-jake@jakejoyner.com>
 <20261129233042.GD2118@sol>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026 at 03:30:42PM -0800, Eric Biggers wrote:
> The commit message is awfully verbose, but this looks correct.  It would
> be a bit simpler to write it as the following, though:
>
>     s = (verity_position_at_level(v, v->data_blocks - 1, i) >>
>         v->hash_per_block_bits) + 1;

Thanks. Mikulas had already applied v2, so I sent this as a follow-up on
top of for-next:

https://lore.kernel.org/r/20261207024157.75198-1-jake@jakejoyner.com
